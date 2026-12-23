import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class OrdersView extends ConsumerWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '07 //',
          title: 'Production & Order Management',
          subtitle: 'Includes urgent 1,000-unit flagship order ORD-1001, job dependencies, and rerouted operation schedule.',
          trailing: FmButton(
            label: 'New Order',
            icon: Icons.add,
            compact: true,
            style: FmButtonStyle.accent,
            onPressed: () => _openCreateDialog(context, ctrl),
          ),
        ),
        const SizedBox(height: 16),

        // Orders Table / Cards
        ...dash.orders.map((o) {
          final orderOps = dash.jobOperations.where((op) => op.orderCode == o.orderCode).toList()
            ..sort((a, b) => a.sequenceIndex.compareTo(b.sequenceIndex));
          final isLate = o.estimatedCompletionMinutes > o.deadlineMinutes;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FmPanel(
              borderColor: o.isUrgentDemo ? FmColors.ink : FmColors.border,
              color: o.isUrgentDemo ? const Color(0xFFFDFFF4) : FmColors.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(o.orderCode, style: FmTypography.display(22)),
                            if (o.isUrgentDemo)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                color: FmColors.accent,
                                child: Text('URGENT 1,000-UNIT DEMO', style: FmTypography.mono(9.5, weight: FontWeight.w700)),
                              ),
                            FmStatusTag(label: o.status, statusKey: o.status),
                            Text('${o.quantity} units (${o.completedQty} done)', style: FmTypography.mono(11, weight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 120,
                        child: DropdownButton<String>(
                          value: o.priority,
                          isDense: true,
                          isExpanded: true,
                          style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w700),
                          items: const [
                            DropdownMenuItem(value: 'urgent', child: Text('URGENT')),
                            DropdownMenuItem(value: 'high', child: Text('HIGH')),
                            DropdownMenuItem(value: 'normal', child: Text('NORMAL')),
                            DropdownMenuItem(value: 'low', child: Text('LOW')),
                          ],
                          onChanged: (v) {
                            if (v != null) ctrl.updateOrderPriority(o.orderCode, v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: Text('${o.productType} · Stage: ${o.currentStage}', style: FmTypography.body(13, color: FmColors.muted))),
                      Text(
                        'ETA t=${o.estimatedCompletionMinutes.toStringAsFixed(0)}m / Due t=${o.deadlineMinutes.toStringAsFixed(0)}m',
                        style: FmTypography.mono(11, color: isLate ? FmColors.critical : FmColors.healthy, weight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Progress Bar
                  Container(
                    height: 8,
                    color: FmColors.surface2,
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: (o.progressPercent / 100.0).clamp(0.02, 1.0),
                      child: Container(color: o.isUrgentDemo ? FmColors.ink : FmColors.healthy),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Functional Gantt-style Operation Sequence Strip
                  Text('OPERATION PIPELINE (GANTT SEQUENCE)', style: FmTypography.mono(9.5, color: FmColors.muted, weight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: orderOps.map((op) {
                      final col = FmColors.statusColor(op.status);
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        decoration: BoxDecoration(
                          color: FmColors.statusBg(op.status),
                          border: Border.all(color: col.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${op.sequenceIndex}. ${op.operationName}', style: FmTypography.body(11.5, weight: FontWeight.w700)),
                            Text(
                              '${op.assignedMachineCode} · ${op.remainingMinutes.toStringAsFixed(0)}/${op.durationMinutes.toStringAsFixed(0)}m · ${op.status.toUpperCase()}',
                              style: FmTypography.mono(9.5, color: col, weight: FontWeight.w600),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  void _openCreateDialog(BuildContext context, FactoryController ctrl) {
    final prodCtrl = TextEditingController(text: 'Precision Gear Housing');
    final qtyCtrl = TextEditingController(text: '500');
    final deadCtrl = TextEditingController(text: '260');
    var priority = 'high';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: FmColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3), side: const BorderSide(color: FmColors.ink)),
          title: Text('CREATE SIMULATED ORDER', style: FmTypography.display(22)),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: prodCtrl, decoration: const InputDecoration(labelText: 'Product Type')),
                const SizedBox(height: 10),
                TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity (units)')),
                const SizedBox(height: 10),
                TextField(controller: deadCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Deadline (sim minutes)')),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: priority,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: const [
                    DropdownMenuItem(value: 'urgent', child: Text('Urgent')),
                    DropdownMenuItem(value: 'high', child: Text('High')),
                    DropdownMenuItem(value: 'normal', child: Text('Normal')),
                    DropdownMenuItem(value: 'low', child: Text('Low')),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => priority = v);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCEL')),
            FmButton(
              label: 'Create Order',
              style: FmButtonStyle.accent,
              compact: true,
              onPressed: () {
                final qty = int.tryParse(qtyCtrl.text.trim()) ?? 0;
                final dl = double.tryParse(deadCtrl.text.trim()) ?? 260;
                if (prodCtrl.text.trim().isEmpty || qty <= 0) return;
                Navigator.pop(ctx);
                ctrl.createOrder(
                  productType: prodCtrl.text.trim(),
                  quantity: qty,
                  priority: priority,
                  deadlineMinutes: dl,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
