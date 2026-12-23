import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart' hide Factory;
import '../generated/protocol.dart';

/// Structured summary returned by the optional LLM provider.
class LlmAgentNarrative {
  final String agentSummary;
  final String conflictResolution;
  final String recommendationRationale;
  final String mode; // llm-assisted | deterministic-fallback
  final String provider;

  const LlmAgentNarrative({
    required this.agentSummary,
    required this.conflictResolution,
    required this.recommendationRationale,
    required this.mode,
    required this.provider,
  });
}

/// Configurable server-side LLM adapter supporting Gemini or OpenAI-compatible APIs.
/// Strictly enforces:
/// - No secrets exposed to Flutter Web or logged
/// - Timeouts, bounded retries, rate limiting
/// - Structured JSON extraction & validation
/// - Read-only tool summary context (cannot execute commands or bypass approvals)
/// - Transparent deterministic fallback when API key is missing or fails
class LlmAdapter {
  static final Map<String, DateTime> _lastCallByFactory = {};
  static const Duration minCallSpacing = Duration(seconds: 3);

  static ({String provider, String apiKey, String model, String baseUrl}) _config(
    Session session,
  ) {
    final envProvider = Platform.environment['FACTORYMIND_LLM_PROVIDER']?.trim().toLowerCase();
    final passwordProvider = session.passwords['llmProvider']?.trim().toLowerCase();
    final geminiKey = (Platform.environment['GEMINI_API_KEY'] ?? session.passwords['geminiApiKey'] ?? '').trim();
    final openaiKey = (Platform.environment['OPENAI_API_KEY'] ?? session.passwords['openaiApiKey'] ?? '').trim();

    String provider = envProvider?.isNotEmpty == true
        ? envProvider!
        : (passwordProvider?.isNotEmpty == true ? passwordProvider! : 'auto');

    if (provider == 'auto') {
      if (geminiKey.isNotEmpty) {
        provider = 'gemini';
      } else if (openaiKey.isNotEmpty) {
        provider = 'openai';
      } else {
        provider = 'none';
      }
    }

    if (provider == 'gemini' && geminiKey.isNotEmpty) {
      final model = (Platform.environment['GEMINI_MODEL'] ??
              session.passwords['geminiModel'] ??
              'gemini-2.5-flash')
          .trim();
      return (
        provider: 'gemini',
        apiKey: geminiKey,
        model: model,
        baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
      );
    }

    if (provider == 'openai' && openaiKey.isNotEmpty) {
      final model = (Platform.environment['OPENAI_MODEL'] ??
              session.passwords['openaiModel'] ??
              'gpt-4o-mini')
          .trim();
      final baseUrl = (Platform.environment['OPENAI_BASE_URL'] ??
              session.passwords['openaiBaseUrl'] ??
              'https://api.openai.com/v1')
          .trim();
      return (
        provider: 'openai',
        apiKey: openaiKey,
        model: model,
        baseUrl: baseUrl,
      );
    }

    return (provider: 'none', apiKey: '', model: 'deterministic-rules', baseUrl: '');
  }

  /// Reports active AI mode truthfully so the UI never mislabels fallback outputs.
  static AiStatusDto status(Session session, {bool factoryLlmEnabled = true}) {
    final cfg = _config(session);
    if (!factoryLlmEnabled || cfg.provider == 'none' || cfg.apiKey.isEmpty) {
      return AiStatusDto(
        mode: 'deterministic-fallback',
        provider: 'Built-in Dart Engine',
        model: 'deterministic-rules-v1',
        isConfigured: false,
        note: factoryLlmEnabled
            ? 'No external LLM API key configured on server. Running transparent deterministic agent logic.'
            : 'LLM assistance disabled in scenario settings. Running deterministic agent logic.',
      );
    }
    return AiStatusDto(
      mode: 'llm-assisted',
      provider: cfg.provider,
      model: cfg.model,
      isConfigured: true,
      note: 'Server-side ${cfg.provider} (${cfg.model}) active with deterministic tool verification and fallback.',
    );
  }

  /// Synthesizes concise structured reasoning over already-computed deterministic
  /// tool outputs. Never allows arbitrary tool execution or bypassing approvals.
  static Future<LlmAgentNarrative?> synthesize({
    required Session session,
    required String factoryCode,
    required bool factoryLlmEnabled,
    required Map<String, dynamic> structuredContext,
  }) async {
    final cfg = _config(session);
    if (!factoryLlmEnabled || cfg.provider == 'none' || cfg.apiKey.isEmpty) {
      return null;
    }

    // Simple per-factory rate limiting.
    final lastCall = _lastCallByFactory[factoryCode];
    if (lastCall != null && DateTime.now().difference(lastCall) < minCallSpacing) {
      return null;
    }
    _lastCallByFactory[factoryCode] = DateTime.now();

    // Limit context size safely.
    final rawContext = jsonEncode(structuredContext);
    final boundedContext =
        rawContext.length > 5500 ? rawContext.substring(0, 5500) : rawContext;

    const systemPrompt =
        'You are the central orchestrator summarizing verified outputs from 5 industrial agents '
        '(Monitoring, Maintenance, Inventory, Production, Quality). Respond ONLY with valid JSON containing '
        'exactly three string keys: "agentSummary", "conflictResolution", "recommendationRationale". '
        'Keep each concise (max 2 sentences). Never invent numbers not present in the context. '
        'Always note that supervisor approval is required before executing disruptive actions.';

    final timeoutMs =
        int.tryParse(Platform.environment['LLM_TIMEOUT_MS'] ?? '') ?? 8000;
    final maxRetries =
        (int.tryParse(Platform.environment['LLM_MAX_RETRIES'] ?? '') ?? 1).clamp(0, 2);

    for (var attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        String? text;
        if (cfg.provider == 'gemini') {
          text = await _callGemini(
            baseUrl: cfg.baseUrl,
            model: cfg.model,
            apiKey: cfg.apiKey,
            systemPrompt: systemPrompt,
            userPrompt: boundedContext,
            timeout: Duration(milliseconds: timeoutMs),
          );
        } else {
          text = await _callOpenAiCompatible(
            baseUrl: cfg.baseUrl,
            model: cfg.model,
            apiKey: cfg.apiKey,
            systemPrompt: systemPrompt,
            userPrompt: boundedContext,
            timeout: Duration(milliseconds: timeoutMs),
          );
        }
        if (text == null || text.trim().isEmpty) continue;
        final parsed = _extractAndValidateJson(text);
        if (parsed != null) {
          return LlmAgentNarrative(
            agentSummary: parsed['agentSummary']!,
            conflictResolution: parsed['conflictResolution']!,
            recommendationRationale: parsed['recommendationRationale']!,
            mode: 'llm-assisted',
            provider: '${cfg.provider}:${cfg.model}',
          );
        }
      } catch (_) {
        // Never log API keys or raw headers. Retry briefly then fall back cleanly.
        session.log(
          'LLM call attempt ${attempt + 1} failed (${cfg.provider}); using fallback if exhausted.',
          level: LogLevel.warning,
        );
      }
    }
    return null;
  }

  static Future<String?> _callGemini({
    required String baseUrl,
    required String model,
    required String apiKey,
    required String systemPrompt,
    required String userPrompt,
    required Duration timeout,
  }) async {
    final uri = Uri.parse('$baseUrl/models/$model:generateContent?key=$apiKey');
    final resp = await http
        .post(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode({
            'systemInstruction': {
              'parts': [
                {'text': systemPrompt},
              ],
            },
            'contents': [
              {
                'role': 'user',
                'parts': [
                  {'text': userPrompt},
                ],
              },
            ],
            'generationConfig': {
              'temperature': 0.2,
              'maxOutputTokens': 350,
              'responseMimeType': 'application/json',
            },
          }),
        )
        .timeout(timeout);
    if (resp.statusCode != 200) return null;
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    final candidates = data['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) return null;
    final content = (candidates.first as Map<String, dynamic>)['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;
    if (parts == null || parts.isEmpty) return null;
    return (parts.first as Map<String, dynamic>)['text']?.toString();
  }

  static Future<String?> _callOpenAiCompatible({
    required String baseUrl,
    required String model,
    required String apiKey,
    required String systemPrompt,
    required String userPrompt,
    required Duration timeout,
  }) async {
    final uri = Uri.parse('$baseUrl/chat/completions');
    final resp = await http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $apiKey',
          },
          body: jsonEncode({
            'model': model,
            'temperature': 0.2,
            'max_tokens': 350,
            'response_format': {'type': 'json_object'},
            'messages': [
              {'role': 'system', 'content': systemPrompt},
              {'role': 'user', 'content': userPrompt},
            ],
          }),
        )
        .timeout(timeout);
    if (resp.statusCode != 200) return null;
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    final choices = data['choices'] as List<dynamic>?;
    if (choices == null || choices.isEmpty) return null;
    final message = (choices.first as Map<String, dynamic>)['message'] as Map<String, dynamic>?;
    return message?['content']?.toString();
  }

  static Map<String, String>? _extractAndValidateJson(String raw) {
    var cleaned = raw.trim();
    if (cleaned.startsWith('```')) {
      cleaned = cleaned.replaceAll(RegExp(r'^```(?:json)?'), '').replaceAll(RegExp(r'```$'), '').trim();
    }
    final start = cleaned.indexOf('{');
    final end = cleaned.lastIndexOf('}');
    if (start < 0 || end <= start) return null;
    try {
      final map = jsonDecode(cleaned.substring(start, end + 1)) as Map<String, dynamic>;
      final a = map['agentSummary']?.toString().trim() ?? '';
      final c = map['conflictResolution']?.toString().trim() ?? '';
      final r = map['recommendationRationale']?.toString().trim() ?? '';
      if (a.isEmpty || c.isEmpty || r.isEmpty) return null;
      return {
        'agentSummary': a.length > 480 ? a.substring(0, 480) : a,
        'conflictResolution': c.length > 480 ? c.substring(0, 480) : c,
        'recommendationRationale': r.length > 480 ? r.substring(0, 480) : r,
      };
    } catch (_) {
      return null;
    }
  }
}
