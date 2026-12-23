import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';
import '../widgets/fm_digital_twin_canvas.dart';

class DigitalTwinView extends ConsumerWidget {
  const DigitalTwinView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final selected = dash.machines.where((m) => m.machineCode == state.selectedMachineCode).firstOrNull ?? dash.machines.first;
    final recPlan = dash.recoveryPlans.where((p) => p.isRecommended).firstOrNull;
    final impact = state.impactGraph;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '02 //',
          title: 'Factory Digital Twin & Cascading Graph',
          subtitle: 'Interactive schematic (zoom & pan). Click any station to inspect live condition, BFS/DFS downstream blast radius, and backup routes.',
          trailing: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              // Original vs Proposed toggle
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: FmColors.ink),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ToggleTab(
                      label: 'CURRENT STATE',
                      active: !state.showProposedTwin,
                      onTap: () => ctrl.setShowProposedTwin(false),
                    ),
                    _ToggleTab(
                      label: 'PROPOSED RECOVERY',
                      active: state.showProposedTwin,
                      onTap: () => ctrl.setShowProposedTwin(true),
                    ),
                  ],
                ),
              ),
              FmButton(
                label: dash.factoryState.isRunning ? 'Pause' : 'Play',
                icon: dash.factoryState.isRunning ? Icons.pause : Icons.play_arrow,
                compact: true,
                style: FmButtonStyle.outline,
                onPressed: () => ctrl.updateSettings(isRunning: !dash.factoryState.isRunning),
              ),
              FmButton(
                label: 'Step +1',
                icon: Icons.skip_next,
                compact: true,
                onPressed: state.busy ? null : () => ctrl.stepSimulation(1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Legend strip
        Wrap(
          spacing: 16,
          runSpacing: 6,
          children: const [
            _LegendDot(color: FmColors.healthy, label: 'Healthy / Active Backup'),
            _LegendDot(color: FmColors.warning, label: 'Warning / Degraded'),
            _LegendDot(color: FmColors.critical, label: 'Critical / Direct Impact'),
            _LegendDot(color: FmColors.maintenance, label: 'Maintenance / Paused'),
            _LegendDot(color: FmColors.muted, label: 'Dashed: Backup Route'),
          ],
        ),
        const SizedBox(height: 10),

        // Interactive Canvas
        SizedBox(
          height: 430,
          child: FmDigitalTwinCanvas(
            machines: dash.machines,
            dependencies: dash.dependencies,
            selectedMachineCode: selected.machineCode,
            impactGraph: impact,
            showProposed: state.showProposedTwin,
            recommendedPlan: recPlan,
            onSelectMachine: ctrl.selectMachine,
          ),
        ),
        const SizedBox(height: 16),

        // Machine Inspector + Impact Graph Analysis
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;
            final inspector = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(selected.machineCode, style: FmTypography.display(26)),
                      const SizedBox(width: 10),
                      FmStatusTag(label: selected.status, statusKey: selected.status),
                      const Spacer(),
                      Text(selected.zone, style: FmTypography.mono(10.5, color: FmColors.muted)),
                    ],
                  ),
                  Text(selected.name, style: FmTypography.body(14, color: FmColors.muted)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      _MetricBox('TEMPERATURE', '${selected.temperature.toStringAsFixed(1)}°C', 'nom ${selected.nominalTemp.toStringAsFixed(0)} / max ${selected.maxTemp.toStringAsFixed(0)}'),
                      _MetricBox('VIBRATION', '${selected.vibration.toStringAsFixed(2)} mm/s', 'max ${selected.maxVibration.toStringAsFixed(1)}'),
                      _MetricBox('LOAD', '${selected.loadPercent.toStringAsFixed(0)}%', '${selected.energyKw.toStringAsFixed(1)} kW'),
                      _MetricBox('HEALTH / RISK', '${selected.healthScore.toStringAsFixed(0)} / ${selected.riskScore.toStringAsFixed(0)}', 'wear ${(selected.wearFactor * 100).round()}%'),
                      _MetricBox('CAPACITY', '${selected.currentCapacity.toStringAsFixed(0)} / ${selected.processingCapacity.toStringAsFixed(0)}', 'queue: ${selected.queueLength} jobs'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FmNoticeBar(
                    text: 'Condition note: ${selected.anomalyReason ?? "Nominal"}',
                    bgColor: FmColors.bg,
                    color: FmColors.muted,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FmButton(
                        label: 'Inject Overheat Here',
                        icon: Icons.local_fire_department,
                        style: FmButtonStyle.danger,
                        compact: true,
                        onPressed: state.busy
                            ? null
                            : () => ctrl.injectFault(machineCode: selected.machineCode, faultType: 'overheating'),
                      ),
                      FmButton(
                        label: 'Open Telemetry',
                        icon: Icons.show_chart,
                        style: FmButtonStyle.outline,
                        compact: true,
                        onPressed: () => ctrl.navigateTo(FmPage.monitoring),
                      ),
                    ],
                  ),
                ],
              ),
            );

            final impactPanel = FmPanel(
              color: FmColors.dark,
              borderColor: FmColors.ink,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CASCADING IMPACT GRAPH // ${selected.machineCode}', style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  if (impact == null)
                    Text('Select a machine to traverse downstream dependencies.', style: FmTypography.body(13, color: FmColors.darkMuted))
                  else ...[
                    Text(impact.summary, style: FmTypography.body(12.5, color: Colors.white)),
                    const SizedBox(height: 12),
                    _ImpactRow('DIRECT DOWNSTREAM (BFS-1)', impact.directlyAffected),
                    _ImpactRow('INDIRECT DOWNSTREAM (BFS-2+)', impact.indirectlyAffected),
                    _ImpactRow('UPSTREAM BACKPRESSURE (DFS)', impact.upstreamBlocked),
                    _ImpactRow('EXPOSED ORDERS', impact.affectedOrders),
                    _ImpactRow('BACKUP ROUTES', impact.alternativeRoutes),
                    _ImpactRow('MISSING / LOW PARTS', impact.missingParts),
                    _ImpactRow('TOPOLOGICAL FLOW', impact.topologicalOrder),
                  ],
                ],
              ),
            );

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: inspector),
                  const SizedBox(width: 14),
                  Expanded(flex: 6, child: impactPanel),
                ],
              );
            }
            return Column(children: [inspector, const SizedBox(height: 14), impactPanel]);
          },
        ),
      ],
    );
  }
}

class _ToggleTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ToggleTab({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        color: active ? FmColors.ink : FmColors.surface,
        child: Text(
          label,
          style: FmTypography.mono(10.5, color: active ? FmColors.accent : FmColors.ink, weight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 9, height: 9, color: color),
        const SizedBox(width: 5),
        Text(label, style: FmTypography.mono(10.5, color: FmColors.muted)),
      ],
    );
  }
}

class _MetricBox extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  const _MetricBox(this.label, this.value, this.sub);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 142,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: FmColors.bg, border: Border.all(color: FmColors.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: FmTypography.mono(9, color: FmColors.muted, weight: FontWeight.w600)),
          Text(value, style: FmTypography.display(20, weight: FontWeight.w800)),
          Text(sub, style: FmTypography.mono(9.5, color: FmColors.muted)),
        ],
      ),
    );
  }
}

class _ImpactRow extends StatelessWidget {
  final String label;
  final List<String> items;
  const _ImpactRow(this.label, this.items);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: FmTypography.mono(9.5, color: FmColors.darkMuted, weight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(
            items.isEmpty ? 'None' : items.join(' · '),
            style: FmTypography.mono(11, color: items.isEmpty ? FmColors.darkMuted : Colors.white),
          ),
        ],
      ),
    );
  }
}
