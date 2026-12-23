import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart' hide Factory;
import '../generated/protocol.dart';
import '../simulation/seed_factory.dart';

/// Handles isolated anonymous DemoSessions, opaque token hashing,
/// supervisor role enforcement, and simple per-session rate limiting.
class SessionIsolationService {
  static final Random _secureRandom = Random.secure();
  static final Map<String, DateTime> _lastMutationBySession = {};

  static String generateOpaqueToken() {
    final bytes = List<int>.generate(32, (_) => _secureRandom.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String hashToken(String token) {
    return sha256.convert(utf8.encode(token)).toString();
  }

  /// Creates or resumes an isolated DemoSession with its own seeded Factory.
  static Future<(DemoSession, String)> getOrCreateSession(
    Session session, {
    String? existingToken,
    String? displayLabel,
  }) async {
    final now = DateTime.now().toUtc();
    if (existingToken != null && existingToken.trim().length >= 16) {
      final hash = hashToken(existingToken.trim());
      final existing = await DemoSession.db.findFirstRow(
        session,
        where: (t) => t.tokenHash.equals(hash),
      );
      if (existing != null) {
        existing.lastActiveAt = now;
        await DemoSession.db.updateRow(session, existing);
        return (existing, existingToken.trim());
      }
    }

    final rawToken = generateOpaqueToken();
    final hash = hashToken(rawToken);
    final shortCode = hash.substring(0, 8).toUpperCase();
    final factory = await SeedFactoryBuilder.seedNewFactory(
      session,
      code: 'FM-$shortCode',
      name: 'FactoryMind Line A ($shortCode)',
      seed: 20260401,
    );

    final demoSession = await DemoSession.db.insertRow(
      session,
      DemoSession(
        tokenHash: hash,
        displayLabel: (displayLabel?.trim().isNotEmpty == true)
            ? displayLabel!.trim()
            : 'Supervisor-$shortCode',
        factoryId: factory.id!,
        activeRole: 'supervisor',
        aiMode: 'deterministic-fallback',
        llmProvider: 'Built-in Dart Engine',
        createdAt: now,
        lastActiveAt: now,
      ),
    );
    return (demoSession, rawToken);
  }

  /// Strict server-side lookup ensuring one session can NEVER access another factory.
  static Future<DemoSession> requireSession(
    Session session,
    String sessionToken,
  ) async {
    if (sessionToken.trim().length < 16) {
      throw Exception('Invalid or missing session token.');
    }
    final hash = hashToken(sessionToken.trim());
    final found = await DemoSession.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(hash),
    );
    if (found == null) {
      throw Exception('Session not found or expired. Please re-initialize your demo session.');
    }
    found.lastActiveAt = DateTime.now().toUtc();
    await DemoSession.db.updateRow(session, found);
    return found;
  }

  /// Enforces supervisor role on disruptive actions (approvals, executions, quality release).
  static void requireSupervisor(DemoSession demoSession) {
    if (demoSession.activeRole != 'supervisor') {
      throw Exception(
        'Supervisor role required for this action (current role: ${demoSession.activeRole}).',
      );
    }
  }

  /// Simple per-session rate limiter for expensive operations (benchmark, agent reruns).
  static bool allowExpensiveCall(String tokenHash, {Duration minSpacing = const Duration(milliseconds: 600)}) {
    final now = DateTime.now();
    final last = _lastMutationBySession[tokenHash];
    if (last != null && now.difference(last) < minSpacing) {
      return false;
    }
    _lastMutationBySession[tokenHash] = now;
    return true;
  }
}
