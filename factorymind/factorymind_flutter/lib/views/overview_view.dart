import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_charts.dart';
import '../widgets/fm_components.dart';

class OverviewView extends ConsumerWidget {
  const OverviewView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final f = dash.factoryState;
    final recPlan = dash.recoveryPlans.where((p) => p.isRecommended).firstOrNull;
    final pendingApprovals = dash.approvals.where((a) => a.decision == 'pending').toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '01 //',
          title: 'Operations Overview',
          subtitle: 'Live simulation metrics · Clock t=${f.simMinutes.toStringAsFixed(0)}m (tick #${f.simTick}) · State v${f.stateVersion} · Seed ${f.seed}',
          trailing: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              FmButton(
                label: 'DRL-01 Overheat Demo',
                icon: Icons.bolt,
                style: FmButtonStyle.accent,
                compact: true,
                isLoading: state.busy,
                onPressed: () => ctrl.launchScenario('drl01_overheat'),
              ),
              FmButton(
                label: 'Step +3 Ticks',
                icon: Icons.fast_forward,
                style: FmButtonStyle.outline,
                compact: true,
                onPressed: state.busy ? null : () => ctrl.stepSimulation(3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Dynamic 9-KPI Grid (strictly computed from backend DB rows)
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 1100 ? 5 : (constraints.maxWidth >= 700 ? 3 : 2);
            const gap = 10.0;
            final w = (constraints.maxWidth - (cols - 1) * gap) / cols;
            final kpis = [
              FmKpiBlock(
                label: 'Factory Health',
                value: '${dash.factoryHealthAvg.toStringAsFixed(1)}%',
                subtext: '${dash.operationalCount}/${dash.machines.length} healthy',
                isDark: true,
              ),
              FmKpiBlock(
                label: 'Machines At Risk',
                value: '${dash.atRiskCount}',
                subtext: dash.atRiskCount == 0 ? 'All nominal' : 'Requires attention',
                valueColor: dash.atRiskCount > 0 ? FmColors.critical : FmColors.healthy,
              ),
              FmKpiBlock(
                label: 'Active Incidents',
                value: '${dash.activeIncidentCount}',
                subtext: '${dash.incidents.length} total logged',
                valueColor: dash.activeIncidentCount > 0 ? FmColors.warning : FmColors.ink,
              ),
              FmKpiBlock(
                label: 'Pending Approvals',
                value: '${dash.pendingApprovalCount}',
                subtext: dash.pendingApprovalCount > 0 ? 'Supervisor gate active' : 'Queue clear',
                isAccent: dash.pendingApprovalCount > 0,
              ),
              FmKpiBlock(
                label: 'Throughput',
                value: dash.throughputUnitsPerHr.toStringAsFixed(0),
                subtext: 'units/hr simulated',
              ),
              FmKpiBlock(
                label: 'Orders At Risk',
                value: '${dash.ordersAtRiskCount}',
                subtext: '${dash.orders.length} active orders',
                valueColor: dash.ordersAtRiskCount > 0 ? FmColors.critical : FmColors.ink,
              ),
              FmKpiBlock(
                label: 'Total Downtime',
                value: '${dash.totalDowntimeMin.toStringAsFixed(0)}m',
                subtext: 'cumulative line loss',
              ),
              FmKpiBlock(
                label: 'Energy Draw',
                value: '${dash.totalEnergyKw.toStringAsFixed(0)}kW',
                subtext: '8-machine total load',
              ),
              FmKpiBlock(
                label: 'Operational Units',
                value: '${dash.operationalCount}/8',
                subtext: 'AI: ${dash.aiStatus.mode == "llm-assisted" ? "LLM" : "Deterministic"}',
              ),
              FmKpiBlock(
                label: 'Batches Held',
                value: '${dash.qualityBatches.where((b) => b.status == "quarantined" || b.status == "inspectionRequired" || b.status == "rework").length}',
                subtext: '${dash.qualityBatches.length} total QC batches',
                valueColor: dash.qualityBatches.any((b) => b.status == "quarantined" || b.status == "inspectionRequired")
                    ? FmColors.warning
                    : FmColors.healthy,
              ),
            ];
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: kpis.map((k) => SizedBox(width: w, child: k)).toList(),
            );
          },
        ),
        const SizedBox(height: 16),

        // Actionable pending approval callout banner
        if (pendingApprovals.isNotEmpty && recPlan != null) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FmColors.dark,
              border: Border.all(color: FmColors.accent, width: 2),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Wrap(
              spacing: 14,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SUPERVISOR APPROVAL REQUIRED // ${pendingApprovals.first.incidentCode}',
                      style: FmTypography.mono(10.5, color: FmColors.accent, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Recommended: ${recPlan.title}',
                      style: FmTypography.display(20, color: Colors.white),
                    ),
                    Text(
                      'Est. downtime ${recPlan.estimatedDowntimeMin}m · Cost \$${recPlan.estimatedCost.round()} · Delay ${recPlan.estimatedDelayMin}m · Normalized score ${recPlan.normalizedScore.toStringAsFixed(3)}',
                      style: FmTypography.mono(11, color: FmColors.darkMuted),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    FmButton(
                      label: 'Inspect Plans',
                      style: FmButtonStyle.outline,
                      compact: true,
                      onPressed: () => ctrl.navigateTo(FmPage.recovery),
                    ),
                    FmButton(
                      label: 'Review & Approve',
                      icon: Icons.verified_user,
                      style: FmButtonStyle.accent,
                      compact: true,
                      onPressed: () => ctrl.navigateTo(FmPage.approvals),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Live 8-Machine Status Matrix
        FmPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text('LIVE PRODUCTION LINE STATUS (8 MACHINES)', style: FmTypography.mono(11, weight: FontWeight.w700)),
                  ),
                  TextButton(
                    onPressed: () => ctrl.navigateTo(FmPage.digitalTwin),
                    child: Text('OPEN DIGITAL TWIN →', style: FmTypography.mono(10.5, color: FmColors.ink, weight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 960 ? 4 : (constraints.maxWidth >= 560 ? 2 : 1);
                  const gap = 10.0;
                  final cw = (constraints.maxWidth - (cols - 1) * gap) / cols;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: dash.machines.map((m) {
                      final isSelected = m.machineCode == state.selectedMachineCode;
                      return SizedBox(
                        width: cw,
                        child: InkWell(
                          onTap: () {
                            ctrl.selectMachine(m.machineCode);
                            ctrl.navigateTo(FmPage.monitoring);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isSelected ? FmColors.bg : FmColors.surface,
                              border: Border.all(
                                color: m.status == 'critical' || m.status == 'failed'
                                    ? FmColors.critical
                                    : (isSelected ? FmColors.ink : FmColors.border),
                                width: isSelected || m.status == 'critical' || m.status == 'failed' ? 1.5 : 1,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(m.machineCode, style: FmTypography.mono(12, weight: FontWeight.w700)),
                                    const Spacer(),
                                    FmStatusTag(label: m.status, statusKey: m.status),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(m.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: FmTypography.body(12, color: FmColors.muted)),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${m.temperature.toStringAsFixed(1)}°C', style: FmTypography.mono(11, weight: FontWeight.w600)),
                                    Text('${m.vibration.toStringAsFixed(2)} mm/s', style: FmTypography.mono(10.5, color: FmColors.muted)),
                                    Text('R:${m.riskScore.round()}', style: FmTypography.mono(10.5, color: FmColors.statusColor(m.status), weight: FontWeight.w700)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Telemetry Trend + Agent Summary / Incident Timeline split
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            final telPanel = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'TELEMETRY TREND // ${state.selectedMachineCode}',
                          style: FmTypography.mono(11, weight: FontWeight.w700),
                        ),
                      ),
                      DropdownButton<String>(
                        value: state.selectedMachineCode,
                        isDense: true,
                        underline: const SizedBox.shrink(),
                        style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600),
                        items: dash.machines
                            .map((m) => DropdownMenuItem(value: m.machineCode, child: Text(m.machineCode)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) ctrl.selectMachine(v);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Builder(
                    builder: (_) {
                      final m = dash.machines.where((x) => x.machineCode == state.selectedMachineCode).firstOrNull;
                      final pts = state.selectedTelemetry;
                      return FmLineChart(
                        title: 'Temperature',
                        unit: '°C',
                        values: pts.map((r) => r.temperature).toList(),
                        xLabels: pts.map((r) => 't${r.simMinutes.toStringAsFixed(0)}m').toList(),
                        lineColor: m != null && (m.status == 'critical' || m.status == 'failed')
                            ? FmColors.critical
                            : FmColors.ink,
                        nominalLine: m?.nominalTemp,
                        maxLine: m?.maxTemp,
                        height: 165,
                      );
                    },
                  ),
                ],
              ),
            );

            final agentPanel = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text('5-AGENT ACTIVITY SUMMARY', style: FmTypography.mono(11, weight: FontWeight.w700)),
                      ),
                      TextButton(
                        onPressed: () => ctrl.navigateTo(FmPage.agents),
                        child: Text('VIEW ALL →', style: FmTypography.mono(10.5, color: FmColors.ink, weight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  if (dash.latestAgentResults.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No incident investigation executed yet. Launch the DRL-01 Overheat demo to watch all 5 agents coordinate in real time.',
                        style: FmTypography.body(13, color: FmColors.muted),
                      ),
                    )
                  else
                    ...dash.latestAgentResults.map(
                      (a) => Container(
                        margin: const EdgeInsets.only(bottom: 7),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: FmColors.bg,
                          border: Border.all(color: FmColors.border),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              color: FmColors.ink,
                              alignment: Alignment.center,
                              child: Text('0${a.agentIndex}', style: FmTypography.mono(10, color: FmColors.accent, weight: FontWeight.w700)),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(a.agentName, style: FmTypography.body(12.5, weight: FontWeight.w700)),
                                  Text(a.decisionSummary, maxLines: 2, overflow: TextOverflow.ellipsis, style: FmTypography.body(11.5, color: FmColors.muted)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: telPanel),
                  const SizedBox(width: 14),
                  Expanded(flex: 5, child: agentPanel),
                ],
              );
            }
            return Column(children: [telPanel, const SizedBox(height: 14), agentPanel]);
          },
        ),
        const SizedBox(height: 16),

        // Recent Incident Timeline
        FmPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text('RECENT INCIDENT TIMELINE', style: FmTypography.mono(11, weight: FontWeight.w700))),
                  TextButton(
                    onPressed: () => ctrl.navigateTo(FmPage.incidents),
                    child: Text('FAULT CENTER →', style: FmTypography.mono(10.5, color: FmColors.ink, weight: FontWeight.w700)),
                  ),
                ],
              ),
              if (dash.incidents.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('No active or historical incidents in this session.'),
                )
              else
                ...dash.incidents.take(5).map(
                      (inc) => Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: const BoxDecoration(
                          border: Border(top: BorderSide(color: FmColors.border)),
                        ),
                        child: Row(
                          children: [
                            Text(inc.incidentCode, style: FmTypography.mono(11, weight: FontWeight.w700)),
                            const SizedBox(width: 10),
                            FmStatusTag(label: inc.status, statusKey: inc.status),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${inc.title} — ${inc.description}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FmTypography.body(12.5),
                              ),
                            ),
                            Text('t=${inc.detectedAtSimMin.toStringAsFixed(0)}m', style: FmTypography.mono(10.5, color: FmColors.muted)),
                          ],
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ],
    );
  }
}
