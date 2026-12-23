import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../utils/download_helper.dart';
import '../widgets/fm_charts.dart';
import '../widgets/fm_components.dart';

class AnalyticsView extends ConsumerStatefulWidget {
  const AnalyticsView({super.key});

  @override
  ConsumerState<AnalyticsView> createState() => _AnalyticsViewState();
}

class _AnalyticsViewState extends ConsumerState<AnalyticsView> {
  String _scenario = 'drl01_overheat';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final report = state.evaluationReport;
    final machines = dash.machines;
    final lateOrders = dash.orders.where((o) => o.estimatedCompletionMinutes > o.deadlineMinutes).length;
    final flaggedBatches = dash.qualityBatches.where((b) => b.status != 'passed' && b.status != 'released').length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '12 //',
          title: 'Analytics & 3-Strategy Evaluation Benchmark',
          subtitle: 'Compares Reactive Manual, Fixed-Rule, and FactoryMind Agentic recovery on identical seeded scenarios.',
        ),
        const SizedBox(height: 14),

        // Live Operational KPIs
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            SizedBox(width: 190, child: FmKpiBlock(label: 'Avg Machine Health', value: '${dash.factoryHealthAvg.toStringAsFixed(1)}%', subtext: 'across 8 stations', isDark: true)),
            SizedBox(width: 190, child: FmKpiBlock(label: 'Cumulative Downtime', value: '${dash.totalDowntimeMin.toStringAsFixed(0)}m', subtext: 'live simulation')),
            SizedBox(width: 190, child: FmKpiBlock(label: 'Projected Late Orders', value: '$lateOrders', subtext: 'of ${dash.orders.length} total', valueColor: lateOrders > 0 ? FmColors.critical : FmColors.healthy)),
            SizedBox(width: 190, child: FmKpiBlock(label: 'Flagged Batches', value: '$flaggedBatches', subtext: 'under QC hold')),
          ],
        ),
        const SizedBox(height: 16),

        // Benchmark runner panel
        FmPanel(
          color: FmColors.dark,
          borderColor: FmColors.ink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('RUN IDENTICAL SEEDED BENCHMARK (SLIDE 7 IMPACT EVALUATION)', style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(
                'Runs Reactive Manual, Fixed-Rule, and FactoryMind strategies on identical snapshots using seed ${dash.factoryState.seed}. Zero invented numbers.',
                style: FmTypography.body(12.5, color: FmColors.darkMuted),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: 240,
                    child: DropdownButtonFormField<String>(
                      initialValue: _scenario,
                      decoration: const InputDecoration(labelText: 'Evaluation Scenario', filled: true, fillColor: FmColors.surface),
                      items: const [
                        DropdownMenuItem(value: 'drl01_overheat', child: Text('DRL-01 Overheat')),
                        DropdownMenuItem(value: 'spare_shortage_replan', child: Text('Spare Shortage & Vibration')),
                        DropdownMenuItem(value: 'conveyor_blockage', child: Text('Conveyor Blockage')),
                        DropdownMenuItem(value: 'quality_excursion', child: Text('Quality Excursion')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _scenario = v);
                      },
                    ),
                  ),
                  FmButton(
                    label: 'Run Evaluation',
                    icon: Icons.analytics,
                    style: FmButtonStyle.accent,
                    isLoading: state.busy,
                    onPressed: () => ctrl.runBenchmark(_scenario),
                  ),
                  if (report != null) ...[
                    FmButton(
                      label: 'Download CSV',
                      icon: Icons.download,
                      compact: true,
                      style: FmButtonStyle.outline,
                      onPressed: () {
                        final ok = downloadTextFile(
                          filename: 'factorymind_eval_${report.scenarioKey}.csv',
                          content: report.csvContent,
                          mimeType: 'text/csv',
                        );
                        if (!ok) {
                          Clipboard.setData(ClipboardData(text: report.csvContent));
                        }
                      },
                    ),
                    FmButton(
                      label: 'Download JSON',
                      icon: Icons.code,
                      compact: true,
                      style: FmButtonStyle.outline,
                      onPressed: () {
                        final ok = downloadTextFile(
                          filename: 'factorymind_eval_${report.scenarioKey}.json',
                          content: report.jsonContent,
                          mimeType: 'application/json',
                        );
                        if (!ok) {
                          Clipboard.setData(ClipboardData(text: report.jsonContent));
                        }
                      },
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        if (report != null) ...[
          FmNoticeBar(
            icon: Icons.insights,
            bgColor: FmColors.healthyBg,
            color: FmColors.healthy,
            text: report.summary,
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 820;
              final runs = report.runs;
              final maxDown = runs.map((r) => r.downtimeMinutes).reduce(math.max);
              final maxCost = runs.map((r) => r.recoveryCost).reduce(math.max);
              final maxThru = runs.map((r) => r.throughputUnitsPerHr).reduce(math.max);
              final maxRisk = runs.map((r) => r.qualityRiskScore).reduce(math.max);

              final cards = [
                FmPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DOWNTIME: DETECTION TO VERIFIED RECOVERY (MIN)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      ...runs.map((r) => FmComparisonBar(
                            label: r.strategyLabel,
                            value: r.downtimeMinutes,
                            maxValue: maxDown,
                            formattedValue: '${r.downtimeMinutes.toStringAsFixed(1)}m',
                            color: r.isBaseline ? FmColors.muted : FmColors.healthy,
                            badge: r.isBaseline ? null : 'BEST',
                          )),
                    ],
                  ),
                ),
                FmPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('RECOVERY COST (SIMULATED UNITS)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      ...runs.map((r) => FmComparisonBar(
                            label: r.strategyLabel,
                            value: r.recoveryCost,
                            maxValue: maxCost,
                            formattedValue: '\$${r.recoveryCost.round()}',
                            color: r.isBaseline ? FmColors.warning : FmColors.healthy,
                            badge: r.isBaseline ? null : 'BEST',
                          )),
                    ],
                  ),
                ),
                FmPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('EFFECTIVE THROUGHPUT (UNITS/HR — HIGHER BETTER)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      ...runs.map((r) => FmComparisonBar(
                            label: r.strategyLabel,
                            value: r.throughputUnitsPerHr,
                            maxValue: maxThru,
                            formattedValue: '${r.throughputUnitsPerHr.toStringAsFixed(1)} u/h',
                            color: r.isBaseline ? FmColors.ink : FmColors.healthy,
                          )),
                    ],
                  ),
                ),
                FmPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('QUALITY RISK SCORE (LOWER BETTER)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      ...runs.map((r) => FmComparisonBar(
                            label: r.strategyLabel,
                            value: r.qualityRiskScore,
                            maxValue: maxRisk,
                            formattedValue: '${r.qualityRiskScore.toStringAsFixed(1)} (${r.batchesFlaggedPercent.round()}% flagged)',
                            color: r.isBaseline ? FmColors.critical : FmColors.healthy,
                          )),
                    ],
                  ),
                ),
              ];

              if (wide) {
                return Column(
                  children: [
                    Row(children: [Expanded(child: cards[0]), const SizedBox(width: 14), Expanded(child: cards[1])]),
                    const SizedBox(height: 14),
                    Row(children: [Expanded(child: cards[2]), const SizedBox(width: 14), Expanded(child: cards[3])]),
                  ],
                );
              }
              return Column(children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: c)).toList());
            },
          ),
          const SizedBox(height: 16),
        ],

        // Machine Reliability Bar Overview
        FmPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MACHINE HEALTH / RELIABILITY SNAPSHOT', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
              const SizedBox(height: 10),
              ...machines.map(
                (m) => FmComparisonBar(
                  label: '${m.machineCode} — ${m.name}',
                  value: m.healthScore,
                  maxValue: 100,
                  formattedValue: '${m.healthScore.toStringAsFixed(1)}%',
                  color: FmColors.statusColor(m.status),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
