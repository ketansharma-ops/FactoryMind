import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView> {
  final _seedCtrl = TextEditingController();
  bool _synced = false;

  @override
  void dispose() {
    _seedCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final f = dash.factoryState;
    final boot = state.bootstrap;
    if (!_synced) {
      _seedCtrl.text = f.seed.toString();
      _synced = true;
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const FmSectionHeader(
          index: '13 //',
          title: 'Settings & Scenario Configuration',
          subtitle: 'Deterministic simulation clock, seed control, isolated session identity, AI mode, and role authorization testing.',
        ),
        const SizedBox(height: 16),

        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 820;

            final simPanel = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SIMULATION CLOCK & SEED', style: FmTypography.mono(11, weight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Auto-Advance Simulation Clock', style: FmTypography.body(13.5, weight: FontWeight.w600)),
                    subtitle: Text('Currently ${f.isRunning ? "PLAYING" : "PAUSED"} · t=${f.simMinutes.toStringAsFixed(0)}m (tick #${f.simTick})', style: FmTypography.mono(10.5, color: FmColors.muted)),
                    value: f.isRunning,
                    onChanged: (v) => ctrl.updateSettings(isRunning: v),
                  ),
                  const SizedBox(height: 6),
                  Text('Simulation Speed (${f.speedMultiplier.toStringAsFixed(1)}×)', style: FmTypography.mono(10.5, color: FmColors.muted, weight: FontWeight.w600)),
                  Slider(
                    value: f.speedMultiplier.clamp(0.5, 4.0),
                    min: 0.5,
                    max: 4.0,
                    divisions: 7,
                    label: '${f.speedMultiplier.toStringAsFixed(1)}x',
                    onChanged: (v) => ctrl.updateSettings(speedMultiplier: v),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _seedCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Deterministic Random Seed'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FmButton(
                        label: 'Reset with Seed',
                        icon: Icons.restart_alt,
                        style: FmButtonStyle.primary,
                        compact: true,
                        onPressed: () {
                          final parsed = int.tryParse(_seedCtrl.text.trim()) ?? 20260401;
                          ctrl.resetFactory(newSeed: parsed);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );

            final aiRolePanel = FmPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('AI ENGINE & SESSION AUTHORIZATION', style: FmTypography.mono(11, weight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Enable LLM-Assisted Summaries', style: FmTypography.body(13.5, weight: FontWeight.w600)),
                    subtitle: Text(dash.aiStatus.note, style: FmTypography.body(12, color: FmColors.muted)),
                    value: f.llmEnabled,
                    onChanged: (v) => ctrl.updateSettings(llmEnabled: v),
                  ),
                  const Divider(),
                  const SizedBox(height: 10),
                  Text('ACTIVE SESSION ROLE (TESTS BACKEND APPROVAL GUARD)', style: FmTypography.mono(10, color: FmColors.muted, weight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: boot?.activeRole ?? 'supervisor',
                    decoration: const InputDecoration(labelText: 'Role'),
                    items: const [
                      DropdownMenuItem(value: 'supervisor', child: Text('Supervisor (can approve & execute)')),
                      DropdownMenuItem(value: 'operator', child: Text('Operator (read & monitor only)')),
                      DropdownMenuItem(value: 'viewer', child: Text('Viewer (read-only)')),
                    ],
                    onChanged: (v) {
                      if (v != null) ctrl.updateSettings(activeRole: v);
                    },
                  ),
                  const SizedBox(height: 12),
                  FmNoticeBar(
                    icon: Icons.lock_outline,
                    bgColor: FmColors.bg,
                    color: FmColors.muted,
                    text: 'Isolated Session: ${boot?.factoryCode ?? "—"} (ID #${f.id}). Other visitors cannot view or modify your factory state.',
                  ),
                ],
              ),
            );

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: simPanel),
                  const SizedBox(width: 14),
                  Expanded(child: aiRolePanel),
                ],
              );
            }
            return Column(children: [simPanel, const SizedBox(height: 14), aiRolePanel]);
          },
        ),
      ],
    );
  }
}
