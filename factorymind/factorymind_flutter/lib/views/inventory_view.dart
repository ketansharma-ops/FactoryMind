import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/factory_controller.dart';
import '../theme/fm_theme.dart';
import '../widgets/fm_components.dart';

class InventoryView extends ConsumerStatefulWidget {
  const InventoryView({super.key});

  @override
  ConsumerState<InventoryView> createState() => _InventoryViewState();
}

class _InventoryViewState extends ConsumerState<InventoryView> {
  String _search = '';
  bool _lowOnly = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(factoryControllerProvider);
    final ctrl = ref.read(factoryControllerProvider.notifier);
    final dash = state.dashboard;

    if (dash == null) {
      return const Center(child: CircularProgressIndicator(color: FmColors.ink));
    }

    final items = dash.inventoryItems.where((i) {
      final free = i.availableQty - i.reservedQty;
      if (_lowOnly && free > i.minThreshold) return false;
      if (_search.trim().isNotEmpty) {
        final q = _search.toLowerCase();
        return i.sku.toLowerCase().contains(q) ||
            i.name.toLowerCase().contains(q) ||
            i.compatibleMachines.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    final shortages = dash.inventoryItems.where((i) => (i.availableQty - i.reservedQty) <= 0).length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FmSectionHeader(
          index: '08 //',
          title: 'Inventory & Maintenance',
          subtitle: 'Spare-part stock with non-negative reservation enforcement, alternative SKU mapping, and maintenance ticket history.',
          trailing: shortages > 0
              ? FmStatusTag(label: '$shortages shortage(s)', statusKey: 'critical')
              : const FmStatusTag(label: 'Stock healthy', statusKey: 'healthy'),
        ),
        const SizedBox(height: 14),

        // Search & Filter bar
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 280,
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search SKU, part name, machine...',
                  prefixIcon: Icon(Icons.search, size: 18),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _search = v),
              ),
            ),
            FilterChip(
              label: Text('LOW / ZERO STOCK ONLY', style: FmTypography.mono(10.5, weight: FontWeight.w600)),
              selected: _lowOnly,
              selectedColor: FmColors.accent,
              onSelected: (v) => setState(() => _lowOnly = v),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Spare parts table
        FmPanel(
          padding: EdgeInsets.zero,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(FmColors.bg),
              columns: [
                DataColumn(label: Text('SKU', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('PART NAME', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('MACHINES', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('FREE / MIN', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('UNIT COST', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('LEAD', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('ALT SKU', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('STATUS', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
                DataColumn(label: Text('ADJUST', style: FmTypography.mono(10.5, weight: FontWeight.w700))),
              ],
              rows: items.map((i) {
                final free = i.availableQty - i.reservedQty;
                final status = free <= 0 ? 'failed' : (free < i.minThreshold ? 'warning' : 'healthy');
                return DataRow(
                  cells: [
                    DataCell(Text(i.sku, style: FmTypography.mono(11, weight: FontWeight.w700))),
                    DataCell(Text(i.name, style: FmTypography.body(12.5, weight: FontWeight.w600))),
                    DataCell(Text(i.compatibleMachines, style: FmTypography.mono(10.5, color: FmColors.muted))),
                    DataCell(Text('$free / ${i.minThreshold}', style: FmTypography.mono(11, weight: FontWeight.w700))),
                    DataCell(Text('\$${i.unitCost.round()}', style: FmTypography.mono(11))),
                    DataCell(Text('${i.leadTimeMinutes}m', style: FmTypography.mono(10.5, color: FmColors.muted))),
                    DataCell(Text(i.alternativeSku ?? '—', style: FmTypography.mono(10.5, color: FmColors.muted))),
                    DataCell(FmStatusTag(label: free <= 0 ? 'shortage' : (free < i.minThreshold ? 'low' : 'ok'), statusKey: status)),
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Consume 1 (server-checked non-negative)',
                            icon: const Icon(Icons.remove_circle_outline, size: 18),
                            onPressed: state.busy ? null : () => ctrl.adjustStock(i.sku, -1),
                          ),
                          IconButton(
                            tooltip: 'Restock +1',
                            icon: const Icon(Icons.add_circle_outline, size: 18),
                            onPressed: state.busy ? null : () => ctrl.adjustStock(i.sku, 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Maintenance Ticket Log
        Text('MAINTENANCE TICKETS (${dash.maintenanceTickets.length})', style: FmTypography.mono(11, weight: FontWeight.w700)),
        const SizedBox(height: 8),
        if (dash.maintenanceTickets.isEmpty)
          const FmEmptyState(title: 'No Tickets', description: 'Maintenance tickets will appear here when repairs execute.')
        else
          ...dash.maintenanceTickets.map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FmPanel(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Text(t.ticketCode, style: FmTypography.mono(11, weight: FontWeight.w700)),
                    const SizedBox(width: 10),
                    FmStatusTag(label: t.status, statusKey: t.status),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${t.machineCode}: ${t.issueSummary}', style: FmTypography.body(13, weight: FontWeight.w600)),
                          Text(t.rootCause, maxLines: 1, overflow: TextOverflow.ellipsis, style: FmTypography.body(12, color: FmColors.muted)),
                        ],
                      ),
                    ),
                    Text('\$${t.estimatedCost.round()} · ${t.estimatedMinutes.round()}m', style: FmTypography.mono(10.5, color: FmColors.muted)),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
