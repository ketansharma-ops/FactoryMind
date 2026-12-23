import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_charts.dart';
import '../widgets/fm_components.dart';

class MonitoringView extends ConsumerWidget {
  const MonitoringView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final m = dash.machines.where((x) => x.machineCode == state.selectedMachineCode).firstOrNull ?? dash.machines.first;
    final tel = state.selectedTelemetry;
    final labels = tel.map((r) => 't${r.simMinutes.toStringAsFixed(0)}m').toList();
    final lastReading = tel.isNotEmpty ? tel.last : null;
    final history = dash.maintenanceTickets.where((t) => t.machineCode == m.machineCode).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '03 //',
          title: 'Machine Monitoring & Predictive Maintenance',
          subtitle: 'Deterministic rolling Z-score, EWMA smoothing, threshold pressure, and trend-slope degradation scoring.',
          trailing: FmButton(
            label: 'Sample Telemetry',
            icon: Icons.refresh,
            compact: true,
            style: FmButtonStyle.outline,
            onPressed: state.busy ? null : () => ctrl.stepSimulation(1),
          ),
        ),
        const SizedBox(height: 12),

        // Explicit synthetic estimation disclaimer
        const FmNoticeBar(
          icon: Icons.science_outlined,
          text: 'Model Disclosure: Risk scores, failure estimates, and anomaly thresholds below are synthetic deterministic heuristics for demonstration — not validated real-world industrial predictive models.',
        ),
        const SizedBox(height: 14),

        // Machine selector tabs
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: dash.machines.map((x) {
            final active = x.machineCode == m.machineCode;
            return InkWell(
              onTap: () => ctrl.selectMachine(x.machineCode),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  color: active ? FmColors.ink : FmColors.surface,
                  border: Border.all(
                    color: x.status == 'critical' || x.status == 'failed'
                        ? FmColors.critical
                        : (active ? FmColors.ink : FmColors.border),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 7, height: 7, color: FmColors.statusColor(x.status)),
                    const SizedBox(width: 6),
                    Text(
                      x.machineCode,
                      style: FmTypography.mono(11, color: active ? FmColors.accent : FmColors.ink, weight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),

        // KPI row for selected machine
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 900 ? 5 : 2;
            const gap = 10.0;
            final w = (constraints.maxWidth - (cols - 1) * gap) / cols;
            final items = [
              FmKpiBlock(label: 'Status', value: m.status.toUpperCase(), subtext: m.name, isDark: true, valueColor: m.status == 'healthy' ? FmColors.accent : FmColors.critical),
              FmKpiBlock(label: 'Health Score', value: '${m.healthScore.toStringAsFixed(1)}%', subtext: 'wear ${(m.wearFactor * 100).round()}%'),
              FmKpiBlock(label: 'Failure Risk', value: m.riskScore.toStringAsFixed(1), subtext: '0–100 synthetic score', valueColor: m.riskScore >= 65 ? FmColors.critical : (m.riskScore >= 38 ? FmColors.warning : FmColors.healthy)),
              FmKpiBlock(label: 'Temp Z-Score', value: '${(lastReading?.zScoreTemp ?? 0).toStringAsFixed(2)}σ', subtext: 'EWMA ${m.ewmaTemp.toStringAsFixed(1)}°C'),
              FmKpiBlock(label: 'Vib Z-Score', value: '${(lastReading?.zScoreVibration ?? 0).toStringAsFixed(2)}σ', subtext: 'EWMA ${m.ewmaVibration.toStringAsFixed(2)} mm/s'),
            ];
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: items.map((e) => SizedBox(width: w, child: e)).toList(),
            );
          },
        ),
        const SizedBox(height: 14),

        // 4 live telemetry charts
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 820 ? 2 : 1;
            const gap = 12.0;
            final w = (constraints.maxWidth - (cols - 1) * gap) / cols;
            final charts = [
              FmPanel(
                child: FmLineChart(
                  title: '${m.machineCode} Temperature',
                  unit: '°C',
                  values: tel.map((r) => r.temperature).toList(),
                  xLabels: labels,
                  lineColor: m.temperature >= m.maxTemp ? FmColors.critical : FmColors.ink,
                  nominalLine: m.nominalTemp,
                  maxLine: m.maxTemp,
                ),
              ),
              FmPanel(
                child: FmLineChart(
                  title: '${m.machineCode} Vibration RMS',
                  unit: 'mm/s',
                  values: tel.map((r) => r.vibration).toList(),
                  xLabels: labels,
                  lineColor: m.vibration >= m.maxVibration ? FmColors.critical : FmColors.warning,
                  nominalLine: m.nominalVibration,
                  maxLine: m.maxVibration,
                ),
              ),
              FmPanel(
                child: FmLineChart(
                  title: '${m.machineCode} Load Utilization',
                  unit: '%',
                  values: tel.map((r) => r.loadPercent).toList(),
                  xLabels: labels,
                  lineColor: FmColors.maintenance,
                ),
              ),
              FmPanel(
                child: FmLineChart(
                  title: '${m.machineCode} Health Index',
                  unit: '%',
                  values: tel.map((r) => r.healthScore).toList(),
                  xLabels: labels,
                  lineColor: FmColors.healthy,
                ),
              ),
            ];
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: charts.map((c) => SizedBox(width: w, child: c)).toList(),
            );
          },
        ),
        const SizedBox(height: 14),

        // Risk factors & Maintenance recommendations
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 820;
            final factors = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('DETECTED ANOMALIES & RISK FACTORS', style: FmTypography.mono(11, weight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(m.anomalyReason ?? 'Operating within nominal tolerances.', style: FmTypography.body(13.5)),
                  const SizedBox(height: 10),
                  Text('MAINTENANCE RECOMMENDATION', style: FmTypography.mono(10.5, color: FmColors.muted, weight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(
                    m.status == 'failed' || m.status == 'critical'
                        ? 'Immediate investigation advised. Inspect ${m.machineCode} active fault via Agent Center and review simulated recovery plans before authorizing execution.'
                        : (m.status == 'warning'
                            ? 'Elevated drift detected. Schedule preventive check or reduce station load.'
                            : 'No immediate corrective action required. Continue monitoring rolling Z-scores.'),
                    style: FmTypography.body(13, color: FmColors.muted),
                  ),
                ],
              ),
            );
            final tickets = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MAINTENANCE HISTORY (${m.machineCode})', style: FmTypography.mono(11, weight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  if (history.isEmpty)
                    Text('No maintenance tickets logged for ${m.machineCode}.', style: FmTypography.body(13, color: FmColors.muted))
                  else
                    ...history.map(
                      (t) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(t.ticketCode, style: FmTypography.mono(11, weight: FontWeight.w700)),
                                const SizedBox(width: 8),
                                FmStatusTag(label: t.status, statusKey: t.status),
                                const Spacer(),
                                Text('\$${t.estimatedCost.round()} · ${t.estimatedMinutes.round()}m', style: FmTypography.mono(10.5, color: FmColors.muted)),
                              ],
                            ),
                            Text(t.issueSummary, style: FmTypography.body(12.5)),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: factors),
                  const SizedBox(width: 14),
                  Expanded(child: tickets),
                ],
              );
            }
            return Column(children: [factors, const SizedBox(height: 14), tickets]);
          },
        ),
      ],
    );
  }
}
