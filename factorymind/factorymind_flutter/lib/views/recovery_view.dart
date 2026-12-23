import 'dart:convert';
import 'package:factorymind_client/factorymind_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_charts.dart';
import '../widgets/fm_components.dart';

class RecoveryView extends ConsumerStatefulWidget {
  const RecoveryView({super.key});

  @override
  ConsumerState<RecoveryView> createState() => _RecoveryViewState();
}

class _RecoveryViewState extends ConsumerState<RecoveryView> {
  double _wDown = 0.30;
  double _wCost = 0.20;
  double _wDelay = 0.25;
  double _wThru = 0.15;
  double _wQual = 0.10;
  bool _synced = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    if (!_synced) {
      _wDown = dash.factoryState.weightDowntime;
      _wCost = dash.factoryState.weightCost;
      _wDelay = dash.factoryState.weightDelay;
      _wThru = dash.factoryState.weightThroughput;
      _wQual = dash.factoryState.weightQuality;
      _synced = true;
    }

    final plans = [...dash.recoveryPlans]..sort((a, b) => a.rankOrder.compareTo(b.rankOrder));
    final cfRuns = dash.simulationRuns.where((r) => r.isCounterfactual && r.incidentCode != null).toList();
    final maxDowntime = plans.isEmpty ? 100.0 : plans.map((p) => p.estimatedDowntimeMin).reduce((a, b) => a > b ? a : b);
    final maxCost = plans.isEmpty ? 5000.0 : plans.map((p) => p.estimatedCost).reduce((a, b) => a > b ? a : b);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '06 //',
          title: 'Recovery Planning & Counterfactual Simulation',
          subtitle: 'All candidate plans tested on isolated cloned snapshots (never mutating active inventory or machinery). Lower normalized score wins.',
          trailing: FmButton(
            label: 'Proceed to Approvals',
            icon: Icons.verified_user,
            compact: true,
            style: FmButtonStyle.accent,
            onPressed: () => ctrl.navigateTo(FmPage.approvals),
          ),
        ),
        const SizedBox(height: 14),

        // Interactive Scoring Weights Panel
        FmPanel(
          color: FmColors.dark,
          borderColor: FmColors.ink,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text('NORMALIZED SCORING WEIGHTS (LIVE RE-RANKING)', style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w700)),
                  ),
                  FmButton(
                    label: 'Recompute Ranks',
                    icon: Icons.calculate,
                    compact: true,
                    style: FmButtonStyle.accent,
                    onPressed: plans.isEmpty
                        ? null
                        : () => ctrl.rerankPlans(
                              ScoreWeightsDto(
                                downtime: _wDown,
                                cost: _wCost,
                                delay: _wDelay,
                                throughput: _wThru,
                                quality: _wQual,
                              ),
                              incidentCode: plans.first.incidentCode,
                            ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 900 ? 5 : (constraints.maxWidth >= 540 ? 2 : 1);
                  const gap = 12.0;
                  final sw = (constraints.maxWidth - (cols - 1) * gap) / cols;
                  return Wrap(
                    spacing: gap,
                    runSpacing: 8,
                    children: [
                      _WeightSlider(width: sw, label: 'DOWNTIME', value: _wDown, onChanged: (v) => setState(() => _wDown = v)),
                      _WeightSlider(width: sw, label: 'COST', value: _wCost, onChanged: (v) => setState(() => _wCost = v)),
                      _WeightSlider(width: sw, label: 'DELAY', value: _wDelay, onChanged: (v) => setState(() => _wDelay = v)),
                      _WeightSlider(width: sw, label: 'THROUGHPUT', value: _wThru, onChanged: (v) => setState(() => _wThru = v)),
                      _WeightSlider(width: sw, label: 'QUALITY RISK', value: _wQual, onChanged: (v) => setState(() => _wQual = v)),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        if (plans.isEmpty)
          FmEmptyState(
            title: 'No Recovery Plans Yet',
            description: 'Trigger an incident scenario so the 5 agents generate and simulate counterfactual recovery strategies.',
            action: FmButton(
              label: 'Launch DRL-01 Overheat',
              icon: Icons.bolt,
              style: FmButtonStyle.accent,
              onPressed: () => ctrl.launchScenario('drl01_overheat'),
            ),
          )
        else ...[
          // Side-by-side comparison bar panels
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 820;
              final downChart = FmPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ESTIMATED DOWNTIME (MINUTES — LOWER BETTER)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                    const SizedBox(height: 10),
                    ...plans.map(
                      (p) => FmComparisonBar(
                        label: p.title,
                        value: p.estimatedDowntimeMin,
                        maxValue: maxDowntime,
                        formattedValue: '${p.estimatedDowntimeMin.toStringAsFixed(0)}m',
                        color: !p.isFeasible
                            ? FmColors.border
                            : (p.isRecommended ? FmColors.healthy : FmColors.ink),
                        badge: p.isRecommended ? '#1' : (!p.isFeasible ? 'INFEASIBLE' : null),
                      ),
                    ),
                  ],
                ),
              );
              final costChart = FmPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ESTIMATED RECOVERY COST (SIM UNITS)', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                    const SizedBox(height: 10),
                    ...plans.map(
                      (p) => FmComparisonBar(
                        label: p.title,
                        value: p.estimatedCost,
                        maxValue: maxCost,
                        formattedValue: '\$${p.estimatedCost.round()}',
                        color: !p.isFeasible
                            ? FmColors.border
                            : (p.isRecommended ? FmColors.healthy : FmColors.warning),
                        badge: p.isRecommended ? '#1 SCORE' : (!p.isFeasible ? 'INFEASIBLE' : null),
                      ),
                    ),
                  ],
                ),
              );
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: downChart),
                    const SizedBox(width: 14),
                    Expanded(child: costChart),
                  ],
                );
              }
              return Column(children: [downChart, const SizedBox(height: 14), costChart]);
            },
          ),
          const SizedBox(height: 16),

          // Candidate Plan Cards with Hard Constraint Matrix & Score Breakdown
          ...plans.map((p) {
            final infeas = _decodeStrings(p.infeasibilityReasonsJson);
            final checks = _decodeChecks(p.hardChecksJson);
            final bd = _decodeBreakdown(p.scoreBreakdownJson);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FmPanel(
                color: p.isRecommended ? const Color(0xFFFDFFF0) : FmColors.surface,
                borderColor: p.isRecommended
                    ? FmColors.ink
                    : (!p.isFeasible ? FmColors.critical.withValues(alpha: 0.5) : FmColors.border),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          color: p.isRecommended ? FmColors.accent : (p.isFeasible ? FmColors.ink : FmColors.critical),
                          child: Text(
                            p.isRecommended
                                ? 'RANK #1 · RECOMMENDED'
                                : (p.isFeasible ? 'RANK #${p.rankOrder}' : 'REJECTED · INFEASIBLE'),
                            style: FmTypography.mono(10, color: p.isRecommended ? FmColors.ink : Colors.white, weight: FontWeight.w700),
                          ),
                        ),
                        Text(p.planCode, style: FmTypography.mono(11, weight: FontWeight.w700)),
                        Text('SCORE: ${p.isFeasible ? p.normalizedScore.toStringAsFixed(3) : "N/A"}', style: FmTypography.mono(11, color: FmColors.muted, weight: FontWeight.w600)),
                        Text('SNAPSHOT v${p.stateVersionSnapshot}', style: FmTypography.mono(10, color: FmColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(p.title.toUpperCase(), style: FmTypography.display(22)),
                    const SizedBox(height: 4),
                    Text(p.description, style: FmTypography.body(13, color: FmColors.muted)),
                    const SizedBox(height: 8),
                    Text('Why: ${p.rationale}', style: FmTypography.body(12.5, weight: FontWeight.w600)),
                    if (infeas.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      FmNoticeBar(
                        icon: Icons.block,
                        color: FmColors.critical,
                        bgColor: FmColors.criticalBg,
                        text: 'Infeasibility Reason(s): ${infeas.join(" · ")}',
                      ),
                    ],
                    const SizedBox(height: 10),
                    // Numeric metrics strip
                    Wrap(
                      spacing: 14,
                      runSpacing: 6,
                      children: [
                        _MiniKv('DOWNTIME', '${p.estimatedDowntimeMin}m'),
                        _MiniKv('COST', '\$${p.estimatedCost.round()}'),
                        _MiniKv('DELAY', '${p.estimatedDelayMin}m'),
                        _MiniKv('THRU LOSS', '${p.estimatedThroughputLoss.toStringAsFixed(1)}%'),
                        _MiniKv('QUALITY RISK', '${p.estimatedQualityRisk.toStringAsFixed(1)}'),
                        if (p.requiredPartSku != null) _MiniKv('PART', '${p.requiredPartSku} (x${p.requiredPartQty})'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    if (p.isFeasible)
                      FmStackedScoreBar(
                        downtime: bd['downtime'] ?? 0,
                        cost: bd['cost'] ?? 0,
                        delay: bd['delay'] ?? 0,
                        throughput: bd['throughput'] ?? 0,
                        quality: bd['quality'] ?? 0,
                      ),
                    const SizedBox(height: 10),
                    // Hard constraint checks
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: checks.map((c) {
                        final ok = c['passed'] == true;
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: ok ? FmColors.healthyBg : FmColors.criticalBg,
                            border: Border.all(color: (ok ? FmColors.healthy : FmColors.critical).withValues(alpha: 0.4)),
                          ),
                          child: Text(
                            '${ok ? "PASS" : "FAIL"} · ${c["check"]}: ${c["detail"]}',
                            style: FmTypography.mono(9.5, color: ok ? FmColors.healthy : FmColors.critical, weight: FontWeight.w600),
                          ),
                        );
                      }).toList(),
                    ),
                    if (p.isFeasible) ...[
                      const SizedBox(height: 10),
                      FmButton(
                        label: 'Approve & Execute This Plan',
                        icon: Icons.verified_user,
                        compact: true,
                        style: p.isRecommended ? FmButtonStyle.accent : FmButtonStyle.outline,
                        isLoading: state.busy,
                        onPressed: () async {
                          await ctrl.submitDecision(
                            incidentCode: p.incidentCode,
                            planCode: p.planCode,
                            decision: 'approved',
                            reason: 'Selected from counterfactual comparison view.',
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          if (cfRuns.isNotEmpty) ...[
            const SizedBox(height: 8),
            FmNoticeBar(
              text: 'Note: ${cfRuns.length} counterfactual snapshot run(s) recorded strictly as ESTIMATES. Executed outcomes appear separately in Analytics after supervisor approval.',
              bgColor: FmColors.surface,
              color: FmColors.muted,
            ),
          ],
        ],
      ],
    );
  }

  List<String> _decodeStrings(String raw) {
    try {
      return (jsonDecode(raw) as List<dynamic>).map((e) => e.toString()).toList();
    } catch (_) {
      return const [];
    }
  }

  List<Map<String, dynamic>> _decodeChecks(String raw) {
    try {
      return (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
    } catch (_) {
      return const [];
    }
  }

  Map<String, double> _decodeBreakdown(String raw) {
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in m.entries)
          if (e.value is num) e.key: (e.value as num).toDouble(),
      };
    } catch (_) {
      return const {};
    }
  }
}

class _WeightSlider extends StatelessWidget {
  final double width;
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  const _WeightSlider({
    required this.width,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: FmTypography.mono(9.5, color: FmColors.darkMuted, weight: FontWeight.w600))),
              Text('${(value * 100).round()}%', style: FmTypography.mono(10, color: FmColors.accent, weight: FontWeight.w700)),
            ],
          ),
          Slider(
            value: value.clamp(0.0, 1.0),
            min: 0.0,
            max: 1.0,
            divisions: 20,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _MiniKv extends StatelessWidget {
  final String label;
  final String value;
  const _MiniKv(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: FmTypography.mono(9, color: FmColors.muted)),
        Text(value, style: FmTypography.mono(12, weight: FontWeight.w700)),
      ],
    );
  }
}
