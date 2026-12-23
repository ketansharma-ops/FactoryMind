import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class AuditView extends ConsumerStatefulWidget {
  const AuditView({super.key});

  @override
  ConsumerState<AuditView> createState() => _AuditViewState();
}

class _AuditViewState extends ConsumerState<AuditView> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);

    final events = state.auditEvents.where((e) {
      if (_search.trim().isEmpty) return true;
      final q = _search.toLowerCase();
      return e.title.toLowerCase().contains(q) ||
          e.detail.toLowerCase().contains(q) ||
          (e.incidentCode?.toLowerCase().contains(q) ?? false) ||
          e.actor.toLowerCase().contains(q);
    }).toList();

    final filterTypes = const [
      'all',
      'fault_injected',
      'agent_run_completed',
      'approval_granted',
      'approval_rejected',
      'recovery_verified',
      'replanning_triggered',
      'inventory_updated',
      'quality_decision',
      'benchmark_completed',
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '11 //',
          title: 'Append-Only Audit History',
          subtitle: 'Complete immutable operational log covering faults, agents, plans, approvals, executions, stock, quality, and re-planning.',
          trailing: FmButton(
            label: 'Refresh Log',
            icon: Icons.refresh,
            compact: true,
            style: FmButtonStyle.outline,
            onPressed: () => ctrl.refreshAuditEvents(),
          ),
        ),
        const SizedBox(height: 14),

        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 280,
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search incident, actor, action...',
                  prefixIcon: Icon(Icons.search, size: 18),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _search = v),
              ),
            ),
            DropdownButton<String>(
              value: filterTypes.contains(state.auditFilterType) ? state.auditFilterType : 'all',
              style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600),
              items: filterTypes
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.replaceAll('_', ' ').toUpperCase())))
                  .toList(),
              onChanged: (v) {
                if (v != null) ctrl.refreshAuditEvents(eventType: v);
              },
            ),
          ],
        ),
        const SizedBox(height: 14),

        if (events.isEmpty)
          const FmEmptyState(
            title: 'No Matching Audit Events',
            description: 'Try clearing the search query or selecting "ALL" event types.',
          )
        else
          ...events.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FmPanel(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          color: FmColors.ink,
                          child: Text(e.eventType.toUpperCase(), style: FmTypography.mono(9.5, color: FmColors.accent, weight: FontWeight.w700)),
                        ),
                        if (e.incidentCode != null)
                          Text(e.incidentCode!, style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                        Text('ACTOR: ${e.actor}', style: FmTypography.mono(10, color: FmColors.muted)),
                        Text('t=${e.simMinutes.toStringAsFixed(0)}m', style: FmTypography.mono(10, color: FmColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(e.title, style: FmTypography.body(13.5, weight: FontWeight.w700)),
                    Text(e.detail, style: FmTypography.body(12.5, color: FmColors.muted)),
                    if (e.evidenceJson != null && e.evidenceJson!.trim().isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text('EVIDENCE: ${e.evidenceJson}', style: FmTypography.mono(9.5, color: FmColors.muted)),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
