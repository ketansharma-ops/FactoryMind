import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class QualityView extends ConsumerWidget {
  const QualityView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final batches = dash.qualityBatches;
    final held = batches.where((b) => b.status == 'quarantined' || b.status == 'inspectionRequired' || b.status == 'rework').length;
    final passed = batches.where((b) => b.status == 'passed' || b.status == 'released').length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '09 //',
          title: 'Quality Control & Batch Release Gates',
          subtitle: 'Batches exposed to machine anomalies are automatically flagged and blocked from release until simulated inspection passes.',
        ),
        const SizedBox(height: 14),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            SizedBox(width: 190, child: FmKpiBlock(label: 'Total Batches', value: '${batches.length}', subtext: 'tracked across line', isDark: true)),
            SizedBox(width: 190, child: FmKpiBlock(label: 'Held / Suspect', value: '$held', subtext: 'release gate active', valueColor: held > 0 ? FmColors.critical : FmColors.healthy)),
            SizedBox(width: 190, child: FmKpiBlock(label: 'Passed / Released', value: '$passed', subtext: 'cleared for export', valueColor: FmColors.healthy)),
          ],
        ),
        const SizedBox(height: 14),

        const FmNoticeBar(
          icon: Icons.verified_outlined,
          text: 'Safety Rule: Clicking "Release" on a quarantined or inspection-required batch is blocked server-side until "Pass Inspection" succeeds.',
          bgColor: FmColors.surface,
          color: FmColors.muted,
        ),
        const SizedBox(height: 14),

        ...batches.map(
          (b) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: FmPanel(
              borderColor: (b.status == 'quarantined' || b.status == 'inspectionRequired')
                  ? FmColors.critical
                  : FmColors.border,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(b.batchCode, style: FmTypography.display(22)),
                      FmStatusTag(label: b.status, statusKey: b.status),
                      Text('ORDER: ${b.orderCode}', style: FmTypography.mono(11, color: FmColors.muted)),
                      Text('STATION: ${b.machineCode}', style: FmTypography.mono(11, color: FmColors.muted)),
                      Text('${b.unitCount} units', style: FmTypography.mono(11, weight: FontWeight.w600)),
                      Text(
                        'RISK: ${b.riskScore.toStringAsFixed(1)}',
                        style: FmTypography.mono(11, color: b.riskScore >= 40 ? FmColors.critical : FmColors.healthy, weight: FontWeight.w700),
                      ),
                    ],
                  ),
                  if (b.flaggedReason != null) ...[
                    const SizedBox(height: 6),
                    Text('Flagged: ${b.flaggedReason}', style: FmTypography.body(12.5, color: FmColors.critical, weight: FontWeight.w600)),
                  ],
                  if (b.inspectionNote != null) ...[
                    const SizedBox(height: 4),
                    Text('Note: ${b.inspectionNote}', style: FmTypography.body(12.5, color: FmColors.muted)),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      FmButton(
                        label: 'Pass Inspection',
                        icon: Icons.fact_check,
                        compact: true,
                        style: FmButtonStyle.accent,
                        onPressed: state.busy
                            ? null
                            : () => ctrl.updateQuality(b.batchCode, 'inspect_pass', 'Simulated dimensional & thermal tolerance check passed.'),
                      ),
                      FmButton(
                        label: 'Quarantine',
                        icon: Icons.block,
                        compact: true,
                        style: FmButtonStyle.outline,
                        onPressed: state.busy
                            ? null
                            : () => ctrl.updateQuality(b.batchCode, 'quarantine', 'Held for root-cause inspection.'),
                      ),
                      FmButton(
                        label: 'Rework',
                        icon: Icons.build,
                        compact: true,
                        style: FmButtonStyle.outline,
                        onPressed: state.busy
                            ? null
                            : () => ctrl.updateQuality(b.batchCode, 'rework', 'Routed to rework cell.'),
                      ),
                      FmButton(
                        label: 'Release Batch',
                        icon: Icons.check_circle_outline,
                        compact: true,
                        style: FmButtonStyle.primary,
                        onPressed: state.busy
                            ? null
                            : () => ctrl.updateQuality(b.batchCode, 'release', 'Cleared for export packaging.'),
                      ),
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
