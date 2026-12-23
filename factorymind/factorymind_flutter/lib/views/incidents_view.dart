import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class IncidentsView extends ConsumerStatefulWidget {
  const IncidentsView({super.key});

  @override
  ConsumerState<IncidentsView> createState() => _IncidentsViewState();
}

class _IncidentsViewState extends ConsumerState<IncidentsView> {
  String _machine = 'DRL-01';
  String _faultType = 'overheating';
  bool _depletePart = false;
  String _statusFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final filtered = dash.incidents.where((i) {
      if (_statusFilter == 'all') return true;
      if (_statusFilter == 'active') return i.status != 'resolved' && i.status != 'failed';
      return i.status == _statusFilter;
    }).toList();

    final presets = const [
      ('FLAGSHIP', 'DRL-01 Overheat', 'Thermal spike while urgent 1,000u order ORD-1001 is pending.', 'drl01_overheat'),
      ('RE-PLAN', 'Spare-Part Shortage', 'DRL-01 bearing fault with 0 free SP-DRL-BRG stock.', 'spare_shortage_replan'),
      ('FAILOVER', 'Backup Machine Failure', 'CNC-01 breaks down, then backup CNC-02 overheats.', 'backup_failure'),
      ('CASCADE', 'Conveyor Blockage', 'CNV-01 jam stalls upstream & starves downstream.', 'conveyor_blockage'),
      ('QUALITY', 'Quality Excursion', 'WLD-01 drift flags batch for mandatory quarantine.', 'quality_excursion'),
      ('STRESS', 'Multi-Fault Stress Test', 'Simultaneous DRL-01 overheat + PCK-01 vibration.', 'multi_fault'),
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '04 //',
          title: 'Incident Center & Fault Injection',
          subtitle: 'Launch preset EchoVerse scenarios in one click or inject custom faults into any station.',
          trailing: FmButton(
            label: 'Reset Factory',
            icon: Icons.restart_alt,
            compact: true,
            style: FmButtonStyle.outline,
            onPressed: state.busy ? null : () => ctrl.resetFactory(),
          ),
        ),
        const SizedBox(height: 16),

        // 1-Click Preset Scenarios
        Text('ONE-CLICK PRESET SCENARIOS', style: FmTypography.mono(11, weight: FontWeight.w700)),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 960 ? 3 : (constraints.maxWidth >= 560 ? 2 : 1);
            const gap = 10.0;
            final cw = (constraints.maxWidth - (cols - 1) * gap) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: presets
                  .map(
                    (p) => SizedBox(
                      width: cw,
                      child: FmPanel(
                        color: p.$4 == 'drl01_overheat' ? FmColors.surface : FmColors.bg,
                        borderColor: p.$4 == 'drl01_overheat' ? FmColors.ink : FmColors.border,
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              color: p.$4 == 'drl01_overheat' ? FmColors.accent : FmColors.ink,
                              child: Text(
                                p.$1,
                                style: FmTypography.mono(9, color: p.$4 == 'drl01_overheat' ? FmColors.ink : FmColors.accent, weight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(p.$2.toUpperCase(), style: FmTypography.display(18)),
                            const SizedBox(height: 3),
                            Text(p.$3, style: FmTypography.body(12, color: FmColors.muted)),
                            const SizedBox(height: 10),
                            FmButton(
                              label: 'Launch Scenario',
                              icon: Icons.bolt,
                              compact: true,
                              style: p.$4 == 'drl01_overheat' ? FmButtonStyle.accent : FmButtonStyle.primary,
                              isLoading: state.busy,
                              onPressed: () => ctrl.launchScenario(p.$4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
        const SizedBox(height: 16),

        // Custom Fault Injector
        FmPanel(
          color: FmColors.dark,
          borderColor: FmColors.ink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CUSTOM FAULT INJECTOR', style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(
                'Alters real simulation telemetry, triggers anomaly detection, recalculates cascading graph, and invokes all 5 agents.',
                style: FmTypography.body(12.5, color: FmColors.darkMuted),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: 190,
                    child: DropdownButtonFormField<String>(
                      initialValue: _machine,
                      decoration: const InputDecoration(labelText: 'Target Machine', filled: true, fillColor: FmColors.surface),
                      items: dash.machines
                          .map((m) => DropdownMenuItem(value: m.machineCode, child: Text('${m.machineCode} (${m.machineType})')))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _machine = v);
                      },
                    ),
                  ),
                  SizedBox(
                    width: 230,
                    child: DropdownButtonFormField<String>(
                      initialValue: _faultType,
                      decoration: const InputDecoration(labelText: 'Fault Type', filled: true, fillColor: FmColors.surface),
                      items: const [
                        DropdownMenuItem(value: 'overheating', child: Text('Machine Overheating')),
                        DropdownMenuItem(value: 'vibration', child: Text('Excessive Vibration')),
                        DropdownMenuItem(value: 'breakdown', child: Text('Sudden Breakdown')),
                        DropdownMenuItem(value: 'spare_shortage', child: Text('Spare-Part Shortage')),
                        DropdownMenuItem(value: 'conveyor_blockage', child: Text('Conveyor Blockage')),
                        DropdownMenuItem(value: 'bottleneck', child: Text('Production Bottleneck')),
                        DropdownMenuItem(value: 'quality_failure', child: Text('Quality Failure')),
                        DropdownMenuItem(value: 'backup_failure', child: Text('Backup Machine Failure')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _faultType = v);
                      },
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _depletePart,
                        activeColor: FmColors.accent,
                        checkColor: FmColors.ink,
                        side: const BorderSide(color: Colors.white),
                        onChanged: (v) => setState(() => _depletePart = v ?? false),
                      ),
                      Text('Deplete spare stock', style: FmTypography.body(12.5, color: Colors.white)),
                    ],
                  ),
                  FmButton(
                    label: 'Inject Fault & Run Agents',
                    icon: Icons.warning_amber,
                    style: FmButtonStyle.accent,
                    isLoading: state.busy,
                    onPressed: () => ctrl.injectFault(
                      machineCode: _machine,
                      faultType: _faultType,
                      depletePart: _depletePart,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Incidents List & Filter
        Row(
          children: [
            Expanded(child: Text('INCIDENT LOG (${filtered.length})', style: FmTypography.mono(11, weight: FontWeight.w700))),
            Wrap(
              spacing: 6,
              children: ['all', 'active', 'awaitingApproval', 'resolved', 'rePlanning'].map((f) {
                final active = _statusFilter == f;
                return InkWell(
                  onTap: () => setState(() => _statusFilter = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: active ? FmColors.ink : FmColors.surface,
                      border: Border.all(color: FmColors.border),
                    ),
                    child: Text(f.toUpperCase(), style: FmTypography.mono(10, color: active ? FmColors.accent : FmColors.ink, weight: FontWeight.w600)),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          const FmEmptyState(
            title: 'No Matching Incidents',
            description: 'Inject a fault above or launch one of the preset scenarios to trigger the 5-agent workflow.',
          )
        else
          ...filtered.map(
            (inc) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FmPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(inc.incidentCode, style: FmTypography.mono(12, weight: FontWeight.w700)),
                        FmStatusTag(label: inc.severity, statusKey: inc.severity),
                        FmStatusTag(label: inc.status, statusKey: inc.status),
                        Text('STATE v${inc.stateVersionAtCreate}', style: FmTypography.mono(10, color: FmColors.muted)),
                        Text('MODE: ${inc.aiModeUsed}', style: FmTypography.mono(10, color: FmColors.muted)),
                        Text('t=${inc.detectedAtSimMin.toStringAsFixed(0)}m', style: FmTypography.mono(10, color: FmColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(inc.title, style: FmTypography.display(20)),
                    const SizedBox(height: 3),
                    Text(inc.description, style: FmTypography.body(13, color: FmColors.muted)),
                    if (inc.resolutionSummary != null) ...[
                      const SizedBox(height: 6),
                      FmNoticeBar(text: 'Resolution: ${inc.resolutionSummary}', bgColor: FmColors.healthyBg, color: FmColors.healthy, icon: Icons.check_circle_outline),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        FmButton(label: 'Inspect Agents', compact: true, style: FmButtonStyle.outline, onPressed: () => ctrl.navigateTo(FmPage.agents)),
                        FmButton(label: 'Compare Plans', compact: true, style: FmButtonStyle.outline, onPressed: () => ctrl.navigateTo(FmPage.recovery)),
                        if (inc.status == 'awaitingApproval' || inc.status == 'rePlanning')
                          FmButton(label: 'Approval Center', compact: true, style: FmButtonStyle.accent, onPressed: () => ctrl.navigateTo(FmPage.approvals)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
