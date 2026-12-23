import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_brand_mark.dart';
import '../widgets/fm_components.dart';

/// Retro-editorial industrial landing page inspired by the EchoVerse 2026 PDF
/// and Swiss grid design principles (zero cartoon studio elements).
class LandingView extends ConsumerWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final w = MediaQuery.sizeOf(context).width;
    final isWide = w >= 980;
    final isMid = w >= 660;

    return Scaffold(
      backgroundColor: FmColors.bg,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Editorial Top Header Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 14),
              decoration: const BoxDecoration(
                color: FmColors.bg,
                border: Border(bottom: BorderSide(color: FmColors.border, width: 1)),
              ),
              child: Row(
                children: [
                  const FmBrandMark(size: 32),
                  const SizedBox(width: 10),
                  Text('FACTORYMIND', style: FmTypography.display(22, weight: FontWeight.w800, letterSpacing: 0.4)),
                  const SizedBox(width: 12),
                  if (isMid)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      color: FmColors.surface2,
                      child: Text(
                        'ECHOVERSE 2026 · OPEN INNOVATION',
                        style: FmTypography.mono(10, color: FmColors.muted, weight: FontWeight.w600),
                      ),
                    ),
                  const Spacer(),
                  if (isMid) ...[
                    TextButton(
                      onPressed: () => ctrl.navigateTo(FmPage.overview),
                      child: Text('DASHBOARD', style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600)),
                    ),
                    TextButton(
                      onPressed: () => ctrl.navigateTo(FmPage.digitalTwin),
                      child: Text('DIGITAL TWIN', style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600)),
                    ),
                    TextButton(
                      onPressed: () => ctrl.navigateTo(FmPage.analytics),
                      child: Text('BENCHMARKS', style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600)),
                    ),
                    const SizedBox(width: 10),
                  ],
                  FmButton(
                    label: 'Launch Demo',
                    icon: Icons.play_arrow_sharp,
                    compact: true,
                    style: FmButtonStyle.accent,
                    isLoading: state.busy,
                    onPressed: () => ctrl.launchDemo(scenarioKey: 'drl01_overheat'),
                  ),
                ],
              ),
            ),

            // Asymmetric Hero Band
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: isWide ? 44 : 28),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 6, child: _HeroLeft(state: state, ctrl: ctrl)),
                        const SizedBox(width: 36),
                        Expanded(flex: 5, child: _HeroRightCard(ctrl: ctrl)),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _HeroLeft(state: state, ctrl: ctrl),
                        const SizedBox(height: 24),
                        _HeroRightCard(ctrl: ctrl),
                      ],
                    ),
            ),

            // Signature Electric Yellow Editorial Strip
            Container(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 14),
              decoration: const BoxDecoration(
                color: FmColors.accent,
                border: Border(
                  top: BorderSide(color: FmColors.ink, width: 1.5),
                  bottom: BorderSide(color: FmColors.ink, width: 1.5),
                ),
              ),
              child: Wrap(
                spacing: 24,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '01 MONITORING   /   02 MAINTENANCE   /   03 INVENTORY   /   04 PRODUCTION   /   05 QUALITY CONTROL',
                    style: FmTypography.display(17, weight: FontWeight.w800, letterSpacing: 0.6),
                  ),
                  Text(
                    'SIMULATE  →  APPROVE  →  ACT  →  VERIFY',
                    style: FmTypography.mono(11, weight: FontWeight.w700),
                  ),
                ],
              ),
            ),

            // Dark Charcoal 4-Pillar Solution Band (Matches PDF Slide 3)
            Container(
              color: FmColors.dark,
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: FmColors.accent,
                        child: Text('CORE ARCHITECTURE', style: FmTypography.mono(10.5, weight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'RESILIENT RECOVERY ENGINE',
                          style: FmTypography.display(26, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 900 ? 4 : (constraints.maxWidth >= 560 ? 2 : 1);
                      const gap = 14.0;
                      final itemW = (constraints.maxWidth - (cols - 1) * gap) / cols;
                      final pillars = const [
                        ('01', 'COUNTERFACTUAL TWIN', 'Clone the active factory state, test repair vs rerouting on isolated snapshots, and compare before acting.'),
                        ('02', 'CASCADING IMPACT GRAPH', 'Trace faults through dependent machines, queued jobs, spare stock, and urgent customer deadlines via BFS/DFS.'),
                        ('03', 'MATHEMATICAL NEGOTIATION', 'Score feasible recovery plans with normalized criteria across downtime, cost, delay, throughput, and quality risk.'),
                        ('04', 'FAULT INJECTION & GUARD', 'Inject spare shortages or secondary faults mid-approval to verify safe re-planning and human-in-the-loop control.'),
                      ];
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: pillars
                            .map(
                              (p) => SizedBox(
                                width: itemW,
                                child: Container(
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: FmColors.darkElevated,
                                    border: Border.all(color: FmColors.darkBorder),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(p.$1, style: FmTypography.display(30, color: FmColors.accent)),
                                      const SizedBox(height: 8),
                                      Text(p.$2, style: FmTypography.display(18, color: Colors.white)),
                                      const SizedBox(height: 8),
                                      Text(p.$3, style: FmTypography.body(13, color: FmColors.darkMuted)),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Preset Demo Launch Grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FmSectionHeader(
                    index: '02 //',
                    title: 'One-Click Evaluation Scenarios',
                    subtitle: 'Each visitor receives an isolated Serverpod + PostgreSQL demo factory session.',
                  ),
                  const SizedBox(height: 18),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 900 ? 3 : (constraints.maxWidth >= 560 ? 2 : 1);
                      const gap = 14.0;
                      final cardW = (constraints.maxWidth - (cols - 1) * gap) / cols;
                      final cards = [
                        ('FLAGSHIP DEMO', 'DRL-01 Overheating', 'Thermal fault hits drilling while urgent 1,000-unit order ORD-1001 is active. Full 5-agent workflow.', 'drl01_overheat', true),
                        ('RE-PLANNING', 'Spare-Part Shortage', 'Bearing fault with 0 free SP-DRL-BRG stock. Proves infeasible plan rejection & alternative part routing.', 'spare_shortage_replan', false),
                        ('CASCADING', 'Conveyor Blockage', 'CNV-01 transfer jam highlights upstream backpressure and downstream starvation across 6 stations.', 'conveyor_blockage', false),
                      ];
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: cards
                            .map(
                              (c) => SizedBox(
                                width: cardW,
                                child: FmPanel(
                                  color: c.$5 ? FmColors.surface : FmColors.bg,
                                  borderColor: c.$5 ? FmColors.ink : FmColors.border,
                                  padding: const EdgeInsets.all(18),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        color: c.$5 ? FmColors.accent : FmColors.ink,
                                        child: Text(
                                          c.$1,
                                          style: FmTypography.mono(9.5, color: c.$5 ? FmColors.ink : FmColors.accent, weight: FontWeight.w700),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(c.$2.toUpperCase(), style: FmTypography.display(22)),
                                      const SizedBox(height: 6),
                                      Text(c.$3, style: FmTypography.body(13, color: FmColors.muted)),
                                      const SizedBox(height: 14),
                                      FmButton(
                                        label: 'Run Scenario',
                                        icon: Icons.arrow_forward,
                                        compact: true,
                                        style: c.$5 ? FmButtonStyle.primary : FmButtonStyle.outline,
                                        isLoading: state.busy,
                                        onPressed: () => ctrl.launchDemo(scenarioKey: c.$4),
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
                ],
              ),
            ),

            // Editorial Footer
            Container(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 20, vertical: 20),
              decoration: const BoxDecoration(
                color: FmColors.surface2,
                border: Border(top: BorderSide(color: FmColors.border)),
              ),
              child: Wrap(
                spacing: 20,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    'FACTORYMIND · PREDICT. SIMULATE. RECOVER.',
                    style: FmTypography.mono(11, weight: FontWeight.w700),
                  ),
                  Text(
                    'BUILT WITH FLUTTER WEB + SERVERPOD (DART) + POSTGRESQL · SIMULATED FACTORY ONLY',
                    style: FmTypography.mono(10.5, color: FmColors.muted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroLeft extends StatelessWidget {
  final FmAppState state;
  final FactoryController ctrl;
  const _HeroLeft({required this.state, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final aiMode = state.dashboard?.aiStatus.mode ?? state.bootstrap?.aiStatus.mode ?? 'deterministic-fallback';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              color: FmColors.ink,
              child: Text('ROUND 1 : OPEN INNOVATION', style: FmTypography.mono(10.5, color: FmColors.accent, weight: FontWeight.w600)),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: FmColors.surface,
                border: Border.all(color: FmColors.border),
              ),
              child: Text(
                aiMode == 'llm-assisted' ? 'LLM-ASSISTED MODE' : 'DETERMINISTIC ENGINE',
                style: FmTypography.mono(10, color: FmColors.muted, weight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'PREDICT.\nSIMULATE.\nRECOVER.',
          style: FmTypography.display(68, weight: FontWeight.w800, height: 0.90, letterSpacing: -1.0),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            'Autonomous agentic AI for resilient industrial operations. Five specialized Dart agents monitor an 8-machine digital twin, trace cascading disruptions, simulate counterfactual recovery plans, and enforce supervisor approval before acting.',
            style: FmTypography.body(15.5, color: FmColors.muted, height: 1.48),
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            FmButton(
              label: 'Launch Judge Demo (DRL-01)',
              icon: Icons.bolt,
              style: FmButtonStyle.accent,
              isLoading: state.busy,
              onPressed: () => ctrl.launchDemo(scenarioKey: 'drl01_overheat'),
            ),
            FmButton(
              label: 'Open Healthy Factory',
              icon: Icons.dashboard_outlined,
              style: FmButtonStyle.primary,
              onPressed: () => ctrl.launchDemo(scenarioKey: 'explore'),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const FmNoticeBar(
          icon: Icons.shield_outlined,
          bgColor: FmColors.surface,
          color: FmColors.muted,
          text: 'Safety notice: All machinery, telemetry, and spare parts are simulated using synthetic data. Disruptive actions strictly require supervisor approval.',
        ),
      ],
    );
  }
}

class _HeroRightCard extends StatelessWidget {
  final FactoryController ctrl;
  const _HeroRightCard({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: FmColors.dark,
        border: Border.all(color: FmColors.ink, width: 1.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text('SYSTEM SPEC // LINE A', style: FmTypography.mono(10.5, color: FmColors.darkMuted)),
              const Spacer(),
              Text('SEED 20260401', style: FmTypography.mono(10.5, color: FmColors.accent)),
            ],
          ),
          const SizedBox(height: 20),
          const Center(child: FmBrandMark(size: 132)),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: FmColors.accent,
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Text('05', style: FmTypography.display(32, color: FmColors.ink)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'SPECIALISED AGENTS\nORCHESTRATED IN SERVERPOD',
                    style: FmTypography.mono(10.5, color: FmColors.ink, weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: FmColors.darkBorder),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: [
              _MiniSpec('MACHINES', '08 VIRTUAL'),
              _MiniSpec('URGENT ORDER', '1,000 UNITS'),
              _MiniSpec('BACKEND', 'SERVERPOD 4.2'),
              _MiniSpec('DATABASE', 'POSTGRESQL'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniSpec extends StatelessWidget {
  final String label;
  final String value;
  const _MiniSpec(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: FmTypography.mono(9.5, color: FmColors.darkMuted)),
          const SizedBox(height: 2),
          Text(value, style: FmTypography.mono(12, color: Colors.white, weight: FontWeight.w600)),
        ],
      ),
    );
  }
}
