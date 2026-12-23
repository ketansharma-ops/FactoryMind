import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class AgentsView extends ConsumerWidget {
  const AgentsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final run = dash.latestAgentRun;
    final agents = dash.latestAgentResults;
    final ai = dash.aiStatus;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '05 //',
          title: 'AI Agent Activity Center',
          subtitle: 'Central orchestrator coordinating five specialized Dart agents with deterministic tools and evidence.',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            color: ai.mode == 'llm-assisted' ? FmColors.healthy : FmColors.ink,
            child: Text(
              ai.mode == 'llm-assisted'
                  ? 'LLM-ASSISTED (${ai.provider.toUpperCase()})'
                  : 'DETERMINISTIC FALLBACK MODE',
              style: FmTypography.mono(10.5, color: ai.mode == 'llm-assisted' ? Colors.white : FmColors.accent, weight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(height: 12),

        FmNoticeBar(
          icon: Icons.info_outline,
          text: ai.note,
          bgColor: FmColors.surface,
          color: FmColors.muted,
        ),
        const SizedBox(height: 14),

        if (run == null || agents.isEmpty)
          FmEmptyState(
            title: 'Agents Standing By',
            description: 'No incident investigation has been run yet. Launch the flagship DRL-01 Overheat scenario to observe all five specialized agents coordinating with structured outputs and tool logs.',
            action: FmButton(
              label: 'Trigger DRL-01 Overheat',
              icon: Icons.bolt,
              style: FmButtonStyle.accent,
              isLoading: state.busy,
              onPressed: () => ctrl.launchScenario('drl01_overheat'),
            ),
          )
        else ...[
          // Central Orchestrator Summary Banner
          FmPanel(
            color: FmColors.dark,
            borderColor: FmColors.ink,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('CENTRAL ORCHESTRATOR // ${run.orchestratorRunId}', style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w700)),
                    FmStatusTag(label: run.status, statusKey: run.status, inverted: true),
                    Text('INCIDENT: ${run.incidentCode}', style: FmTypography.mono(10.5, color: Colors.white)),
                    Text('DURATION: ${run.totalDurationMs} ms', style: FmTypography.mono(10.5, color: FmColors.darkMuted)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(run.summary, style: FmTypography.body(14, color: Colors.white)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: FmColors.darkElevated,
                    border: Border.all(color: FmColors.accent.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.balance, size: 16, color: FmColors.accent),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Conflict Resolution: ${run.conflictResolution}',
                          style: FmTypography.body(12.5, color: FmColors.accent),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // All 5 Specialized Agent Panels
          ...agents.map((a) {
            final tools = _decodeList(a.toolCallsJson);
            final evidencePretty = _prettyJson(a.evidenceJson);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FmPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          color: FmColors.ink,
                          alignment: Alignment.center,
                          child: Text('0${a.agentIndex}', style: FmTypography.display(20, color: FmColors.accent)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.agentName.toUpperCase(), style: FmTypography.display(20)),
                              Text(a.roleLabel, style: FmTypography.mono(10.5, color: FmColors.muted)),
                            ],
                          ),
                        ),
                        FmStatusTag(label: a.status, statusKey: a.status),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('CONF ${(a.confidence * 100).round()}%', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                            Text('${a.durationMs} ms', style: FmTypography.mono(10, color: FmColors.muted)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Divider(),
                    const SizedBox(height: 10),
                    Text('TASK: ${a.taskSummary}', style: FmTypography.mono(10.5, color: FmColors.muted)),
                    const SizedBox(height: 6),
                    Text(a.decisionSummary, style: FmTypography.body(13.5, weight: FontWeight.w500)),
                    if (a.errorMessage != null) ...[
                      const SizedBox(height: 6),
                      FmNoticeBar(text: a.errorMessage!, color: FmColors.critical, bgColor: FmColors.criticalBg),
                    ],
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: tools
                          .map(
                            (t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                              decoration: BoxDecoration(
                                color: FmColors.bg,
                                border: Border.all(color: FmColors.border),
                              ),
                              child: Text('TOOL: $t', style: FmTypography.mono(10, color: FmColors.ink)),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: Text('STRUCTURED EVIDENCE JSON', style: FmTypography.mono(10.5, color: FmColors.muted, weight: FontWeight.w700)),
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            color: FmColors.dark,
                            child: SelectableText(
                              evidencePretty,
                              style: FmTypography.mono(11, color: FmColors.accent),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  List<String> _decodeList(String raw) {
    try {
      return (jsonDecode(raw) as List<dynamic>).map((e) => e.toString()).toList();
    } catch (_) {
      return const [];
    }
  }

  String _prettyJson(String raw) {
    try {
      return const JsonEncoder.withIndent('  ').convert(jsonDecode(raw));
    } catch (_) {
      return raw;
    }
  }
}
