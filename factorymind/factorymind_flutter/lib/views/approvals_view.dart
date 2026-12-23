import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class ApprovalsView extends ConsumerStatefulWidget {
  const ApprovalsView({super.key});

  @override
  ConsumerState<ApprovalsView> createState() => _ApprovalsViewState();
}

class _ApprovalsViewState extends ConsumerState<ApprovalsView> {
  final _reasonCtrl = TextEditingController(text: 'Reviewed counterfactual scores, spare stock, and batch quarantine plan. Safe to execute.');

  @override
  void dispose() {
    _reasonCtrl.dispose();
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

    final role = state.bootstrap?.activeRole ?? 'supervisor';
    final pending = dash.approvals.where((a) => a.decision == 'pending').toList();
    final history = dash.approvals.where((a) => a.decision != 'pending').toList();
    final planByCode = {for (final p in dash.recoveryPlans) p.planCode: p};

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '10 //',
          title: 'Human Approval Center',
          subtitle: 'Backend-enforced supervisor gate. Prevents unapproved, infeasible, duplicate, or stale state recovery executions.',
          trailing: FmStatusTag(label: 'ROLE: $role', statusKey: role == 'supervisor' ? 'healthy' : 'warning'),
        ),
        const SizedBox(height: 12),

        // Lifecycle Strip matching PDF Slide 4
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: FmColors.dark,
            border: Border.all(color: FmColors.ink),
          ),
          child: Wrap(
            spacing: 14,
            runSpacing: 6,
            alignment: WrapAlignment.spaceAround,
            children: const [
              _StageChip('01 SIMULATE', 'Isolated snapshot'),
              _StageChip('02 APPROVE', 'Supervisor gate', highlight: true),
              _StageChip('03 ACT', 'Transactional exec'),
              _StageChip('04 VERIFY', 'Checks & audit'),
            ],
          ),
        ),
        const SizedBox(height: 14),

        if (role != 'supervisor') ...[
          const FmNoticeBar(
            icon: Icons.lock_outline,
            color: FmColors.critical,
            bgColor: FmColors.criticalBg,
            text: 'Current role is non-supervisor. Approve/Reject/Execute buttons will be blocked by the Serverpod backend. Switch back to Supervisor in Settings to execute.',
          ),
          const SizedBox(height: 12),
        ],

        // Pending Approval Cards
        Text('PENDING APPROVAL REQUESTS (${pending.length})', style: FmTypography.mono(11, weight: FontWeight.w700)),
        const SizedBox(height: 8),
        if (pending.isEmpty)
          FmEmptyState(
            title: 'No Pending Approvals',
            description: 'Trigger an incident scenario to generate recovery plans awaiting supervisor decision.',
            action: FmButton(
              label: 'Launch DRL-01 Overheat',
              icon: Icons.bolt,
              style: FmButtonStyle.accent,
              onPressed: () => ctrl.launchScenario('drl01_overheat'),
            ),
          )
        else ...[
          TextField(
            controller: _reasonCtrl,
            decoration: const InputDecoration(
              labelText: 'Supervisor Rationale / Decision Note',
              hintText: 'Enter approval, rejection, or revision reason...',
            ),
          ),
          const SizedBox(height: 12),
          ...pending.map((a) {
            final plan = planByCode[a.planCode];
            final stale = plan != null && plan.stateVersionSnapshot != dash.factoryState.stateVersion;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FmPanel(
                color: const Color(0xFFFDFFF0),
                borderColor: stale ? FmColors.critical : FmColors.ink,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text('${a.incidentCode} → ${a.planCode}', style: FmTypography.mono(12, weight: FontWeight.w700)),
                        FmStatusTag(label: stale ? 'stale' : a.decision, statusKey: stale ? 'critical' : a.decision),
                        Text('STATE v${a.stateVersionApproved} (LIVE v${dash.factoryState.stateVersion})', style: FmTypography.mono(10.5, color: FmColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (plan != null) ...[
                      Text(plan.title.toUpperCase(), style: FmTypography.display(22)),
                      const SizedBox(height: 4),
                      Text(plan.description, style: FmTypography.body(13, color: FmColors.muted)),
                      const SizedBox(height: 8),
                      Text(
                        'Est. Downtime ${plan.estimatedDowntimeMin}m · Cost \$${plan.estimatedCost.round()} · Delay ${plan.estimatedDelayMin}m · Quality Risk ${plan.estimatedQualityRisk} · Part: ${plan.requiredPartSku ?? "None"}',
                        style: FmTypography.mono(11, weight: FontWeight.w600),
                      ),
                    ],
                    const SizedBox(height: 6),
                    Text('Idempotency key: ${a.executionKey}', style: FmTypography.mono(9.5, color: FmColors.muted)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FmButton(
                          label: 'Approve & Execute',
                          icon: Icons.check_circle,
                          style: FmButtonStyle.accent,
                          isLoading: state.busy,
                          onPressed: () => ctrl.submitDecision(
                            incidentCode: a.incidentCode,
                            planCode: a.planCode,
                            decision: 'approved',
                            reason: _reasonCtrl.text.trim(),
                          ),
                        ),
                        FmButton(
                          label: 'Request Revised Plan',
                          icon: Icons.refresh,
                          style: FmButtonStyle.outline,
                          onPressed: state.busy
                              ? null
                              : () => ctrl.submitDecision(
                                    incidentCode: a.incidentCode,
                                    planCode: a.planCode,
                                    decision: 'revised',
                                    reason: _reasonCtrl.text.trim(),
                                  ),
                        ),
                        FmButton(
                          label: 'Reject Plan',
                          icon: Icons.cancel_outlined,
                          style: FmButtonStyle.danger,
                          onPressed: state.busy
                              ? null
                              : () => ctrl.submitDecision(
                                    incidentCode: a.incidentCode,
                                    planCode: a.planCode,
                                    decision: 'rejected',
                                    reason: _reasonCtrl.text.trim(),
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
        const SizedBox(height: 16),

        // Approval & Execution Audit Receipts
        Text('DECISION & EXECUTION HISTORY (${history.length})', style: FmTypography.mono(11, weight: FontWeight.w700)),
        const SizedBox(height: 8),
        if (history.isEmpty)
          const FmEmptyState(title: 'No Decisions Recorded', description: 'Approved, rejected, revised, or invalidated actions will be permanently logged here.')
        else
          ...history.map(
            (a) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FmPanel(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text('${a.incidentCode} / ${a.planCode}', style: FmTypography.mono(11, weight: FontWeight.w700)),
                        FmStatusTag(label: a.decision, statusKey: a.decision),
                        if (a.isExecuted)
                          FmStatusTag(
                            label: a.verificationPassed == true ? 'verified' : 'check failed',
                            statusKey: a.verificationPassed == true ? 'healthy' : 'critical',
                          ),
                        Text('by ${a.actorName} (${a.actorRole})', style: FmTypography.mono(10, color: FmColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(a.reason, style: FmTypography.body(12.5)),
                    if (a.verificationNote != null)
                      Text('Verification: ${a.verificationNote}', style: FmTypography.body(12, color: FmColors.healthy, weight: FontWeight.w600)),
                    Text('KEY: ${a.executionKey}', style: FmTypography.mono(9, color: FmColors.muted)),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StageChip extends StatelessWidget {
  final String title;
  final String sub;
  final bool highlight;
  const _StageChip(this.title, this.sub, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          color: highlight ? FmColors.accent : FmColors.darkElevated,
          child: Text(
            title,
            style: FmTypography.mono(10.5, color: highlight ? FmColors.ink : Colors.white, weight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 6),
        Text(sub, style: FmTypography.mono(10, color: FmColors.darkMuted)),
      ],
    );
  }
}
