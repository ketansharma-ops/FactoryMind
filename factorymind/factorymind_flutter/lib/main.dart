import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'state/factory_controller.dart';
import 'theme/fm_theme.dart';
import 'views/agents_view.dart';
import 'views/analytics_view.dart';
import 'views/approvals_view.dart';
import 'views/audit_view.dart';
import 'views/digital_twin_view.dart';
import 'views/incidents_view.dart';
import 'views/inventory_view.dart';
import 'views/landing_view.dart';
import 'views/monitoring_view.dart';
import 'views/orders_view.dart';
import 'views/overview_view.dart';
import 'views/quality_view.dart';
import 'views/recovery_view.dart';
import 'views/settings_view.dart';
import 'widgets/fm_brand_mark.dart';
import 'widgets/fm_components.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: FactoryMindApp()));
}

class FactoryMindApp extends StatelessWidget {
  const FactoryMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FactoryMind — Predict. Simulate. Recover.',
      debugShowCheckedModeBanner: false,
      theme: buildFactoryMindTheme(),
      home: const _AppShell(),
    );
  }
}

class _NavEntry {
  final FmPage page;
  final String label;
  final IconData icon;
  final String section;
  const _NavEntry(this.page, this.label, this.icon, this.section);
}

const List<_NavEntry> _navItems = [
  _NavEntry(FmPage.overview, 'Overview', Icons.grid_view_sharp, 'OPS'),
  _NavEntry(FmPage.digitalTwin, 'Digital Twin', Icons.account_tree_outlined, 'OPS'),
  _NavEntry(FmPage.monitoring, 'Monitoring', Icons.show_chart, 'OPS'),
  _NavEntry(FmPage.incidents, 'Fault Center', Icons.warning_amber, 'AGENTS'),
  _NavEntry(FmPage.agents, '5 AI Agents', Icons.hub_outlined, 'AGENTS'),
  _NavEntry(FmPage.recovery, 'Recovery Plans', Icons.compare_arrows, 'AGENTS'),
  _NavEntry(FmPage.approvals, 'Approvals', Icons.verified_user_outlined, 'AGENTS'),
  _NavEntry(FmPage.orders, 'Orders', Icons.inventory_2_outlined, 'PLANT'),
  _NavEntry(FmPage.inventory, 'Inventory', Icons.build_outlined, 'PLANT'),
  _NavEntry(FmPage.quality, 'Quality Control', Icons.fact_check_outlined, 'PLANT'),
  _NavEntry(FmPage.audit, 'Audit History', Icons.receipt_long_outlined, 'RECORDS'),
  _NavEntry(FmPage.analytics, 'Analytics', Icons.analytics_outlined, 'RECORDS'),
  _NavEntry(FmPage.settings, 'Settings', Icons.settings_outlined, 'RECORDS'),
];

class _AppShell extends ConsumerWidget {
  const _AppShell();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);

    if (state.currentPage == FmPage.landing) {
      return const LandingView();
    }

    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final dash = state.dashboard;

    return Scaffold(
      backgroundColor: FmColors.bg,
      drawer: isDesktop
          ? null
          : Drawer(
              backgroundColor: FmColors.dark,
              width: 248,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              child: SafeArea(
                child: _Sidebar(
                  currentPage: state.currentPage,
                  pendingApprovals: dash?.pendingApprovalCount ?? 0,
                  activeIncidents: dash?.activeIncidentCount ?? 0,
                  onSelect: (p) {
                    Navigator.pop(context);
                    ctrl.navigateTo(p);
                  },
                  onHome: () {
                    Navigator.pop(context);
                    ctrl.navigateTo(FmPage.landing);
                  },
                ),
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            SizedBox(
              width: 224,
              child: _Sidebar(
                currentPage: state.currentPage,
                pendingApprovals: dash?.pendingApprovalCount ?? 0,
                activeIncidents: dash?.activeIncidentCount ?? 0,
                onSelect: ctrl.navigateTo,
                onHome: () => ctrl.navigateTo(FmPage.landing),
              ),
            ),
          Expanded(
            child: Column(
              children: [
                // Compact Top Industrial Status Bar
                _TopBar(
                  isDesktop: isDesktop,
                  state: state,
                  ctrl: ctrl,
                ),
                // Live Toast / Error feedback bars
                if (state.error != null)
                  Container(
                    width: double.infinity,
                    color: FmColors.criticalBg,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, size: 16, color: FmColors.critical),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            state.error!,
                            style: FmTypography.mono(11, color: FmColors.critical, weight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.close, size: 16, color: FmColors.critical),
                          onPressed: ctrl.clearError,
                        ),
                      ],
                    ),
                  ),
                if (state.toast != null)
                  Container(
                    width: double.infinity,
                    color: FmColors.accent,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.bolt, size: 15, color: FmColors.ink),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            state.toast!,
                            style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w700),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.close, size: 15, color: FmColors.ink),
                          onPressed: ctrl.clearToast,
                        ),
                      ],
                    ),
                  ),
                // Active view body
                Expanded(
                  child: state.initializing
                      ? const Center(child: CircularProgressIndicator(color: FmColors.ink))
                      : _buildPage(state.currentPage),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(FmPage page) {
    return switch (page) {
      FmPage.landing => const LandingView(),
      FmPage.overview => const OverviewView(),
      FmPage.digitalTwin => const DigitalTwinView(),
      FmPage.monitoring => const MonitoringView(),
      FmPage.incidents => const IncidentsView(),
      FmPage.agents => const AgentsView(),
      FmPage.recovery => const RecoveryView(),
      FmPage.orders => const OrdersView(),
      FmPage.inventory => const InventoryView(),
      FmPage.quality => const QualityView(),
      FmPage.approvals => const ApprovalsView(),
      FmPage.audit => const AuditView(),
      FmPage.analytics => const AnalyticsView(),
      FmPage.settings => const SettingsView(),
    };
  }
}

class _TopBar extends StatelessWidget {
  final bool isDesktop;
  final FmAppState state;
  final FactoryController ctrl;
  const _TopBar({required this.isDesktop, required this.state, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final dash = state.dashboard;
    final f = dash?.factoryState;
    final aiMode = dash?.aiStatus.mode ?? state.bootstrap?.aiStatus.mode ?? 'deterministic-fallback';

    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: const BoxDecoration(
        color: FmColors.surface,
        border: Border(bottom: BorderSide(color: FmColors.border, width: 1)),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu, color: FmColors.ink),
                onPressed: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),
          if (f != null) ...[
            Text(
              't=${f.simMinutes.toStringAsFixed(0)}m',
              style: FmTypography.mono(11.5, weight: FontWeight.w700),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: FmColors.bg,
              child: Text('v${f.stateVersion}', style: FmTypography.mono(10.5, color: FmColors.muted, weight: FontWeight.w600)),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: aiMode == 'llm-assisted' ? FmColors.healthyBg : FmColors.surface2,
              child: Text(
                aiMode == 'llm-assisted' ? 'LLM' : 'DETERMINISTIC',
                style: FmTypography.mono(9.5, color: aiMode == 'llm-assisted' ? FmColors.healthy : FmColors.ink, weight: FontWeight.w700),
              ),
            ),
          ],
          const Spacer(),
          if (f != null) ...[
            IconButton(
              tooltip: f.isRunning ? 'Pause Simulation' : 'Resume Simulation',
              icon: Icon(f.isRunning ? Icons.pause_circle_outline : Icons.play_circle_outline, size: 20),
              onPressed: () => ctrl.updateSettings(isRunning: !f.isRunning),
            ),
            IconButton(
              tooltip: 'Step +1 Tick',
              icon: const Icon(Icons.skip_next, size: 20),
              onPressed: state.busy ? null : () => ctrl.stepSimulation(1),
            ),
            IconButton(
              tooltip: 'Refresh Data',
              icon: const Icon(Icons.refresh, size: 19),
              onPressed: state.busy ? null : ctrl.refreshAll,
            ),
          ],
          if (isDesktop) ...[
            const SizedBox(width: 6),
            FmButton(
              label: 'Reset Demo',
              compact: true,
              style: FmButtonStyle.outline,
              onPressed: state.busy ? null : () => ctrl.resetFactory(),
            ),
          ],
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final FmPage currentPage;
  final int pendingApprovals;
  final int activeIncidents;
  final ValueChanged<FmPage> onSelect;
  final VoidCallback onHome;

  const _Sidebar({
    required this.currentPage,
    required this.pendingApprovals,
    required this.activeIncidents,
    required this.onSelect,
    required this.onHome,
  });

  @override
  Widget build(BuildContext context) {
    String? lastSection;
    return Container(
      color: FmColors.dark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Brand header
          InkWell(
            onTap: onHome,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: FmColors.darkBorder)),
              ),
              child: Row(
                children: [
                  const FmBrandMark(size: 30),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('FACTORYMIND', style: FmTypography.display(20, color: Colors.white, letterSpacing: 0.4)),
                      Text('PREDICT · SIMULATE', style: FmTypography.mono(8.5, color: FmColors.accent, weight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Nav list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: _navItems.expand((item) {
                final showHeader = item.section != lastSection;
                lastSection = item.section;
                final active = item.page == currentPage;
                final badge = item.page == FmPage.approvals && pendingApprovals > 0
                    ? pendingApprovals
                    : (item.page == FmPage.incidents && activeIncidents > 0 ? activeIncidents : 0);

                return [
                  if (showHeader)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
                      child: Text(
                        '// ${item.section}',
                        style: FmTypography.mono(9, color: FmColors.darkMuted, weight: FontWeight.w600),
                      ),
                    ),
                  InkWell(
                    onTap: () => onSelect(item.page),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: active ? FmColors.accent : Colors.transparent,
                        border: Border(
                          left: BorderSide(
                            color: active ? FmColors.ink : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            item.icon,
                            size: 16,
                            color: active ? FmColors.ink : FmColors.darkMuted,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item.label,
                              style: FmTypography.body(
                                13,
                                color: active ? FmColors.ink : Colors.white,
                                weight: active ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          ),
                          if (badge > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                              color: active ? FmColors.ink : FmColors.critical,
                              child: Text(
                                '$badge',
                                style: FmTypography.mono(9.5, color: active ? FmColors.accent : Colors.white, weight: FontWeight.w700),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ];
              }).toList(),
            ),
          ),
          // Footer note
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: FmColors.darkBorder)),
            ),
            child: Text(
              'ECHOVERSE 2026\nSIMULATED LINE ONLY',
              style: FmTypography.mono(8.5, color: FmColors.darkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
