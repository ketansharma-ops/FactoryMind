import 'dart:collection';
import '../generated/protocol.dart';

/// Graph traversal engine (BFS, DFS, topological sort) for cascading
/// industrial disruption analysis across machines, jobs, orders, and spares.
class ImpactGraphEngine {
  static ImpactGraphResultDto analyze({
    required String sourceMachineCode,
    required List<Machine> machines,
    required List<MachineDependency> dependencies,
    required List<JobOperation> operations,
    required List<ProductionOrder> orders,
    required List<InventoryItem> inventory,
    String? requiredPartSku,
  }) {
    final machineByCode = {for (final m in machines) m.machineCode: m};

    // Build directed primary adjacency & reverse adjacency lists.
    final forward = <String, List<String>>{};
    final reverse = <String, List<String>>{};
    final backupRoutes = <String>[];

    for (final m in machines) {
      forward[m.machineCode] = [];
      reverse[m.machineCode] = [];
    }

    for (final dep in dependencies) {
      if (!dep.isActive) continue;
      if (dep.dependencyType == 'backup') {
        final from = machineByCode[dep.fromMachineCode];
        if (from != null && from.status != 'failed' && from.status != 'critical') {
          backupRoutes.add(
            '${dep.fromMachineCode} → ${dep.toMachineCode} (backup, ${(dep.speedFactor * 100).round()}% speed)',
          );
        }
        continue;
      }
      forward.putIfAbsent(dep.fromMachineCode, () => []).add(dep.toMachineCode);
      reverse.putIfAbsent(dep.toMachineCode, () => []).add(dep.fromMachineCode);
    }

    // Also include explicit machine-level backup relationships (e.g., CNC-02 backs up CNC-01/DRL-01).
    for (final m in machines) {
      if (m.backupForCode != null && m.backupForCode!.contains(sourceMachineCode)) {
        if (m.status != 'failed') {
          backupRoutes.add(
            '${m.machineCode} available as backup for $sourceMachineCode (status: ${m.status}, load: ${m.loadPercent.round()}%)',
          );
        }
      }
    }

    // BFS downstream from sourceMachineCode to separate direct vs indirect impact.
    final direct = <String>[];
    final indirect = <String>[];
    final visitedDown = <String>{sourceMachineCode};
    final queue = Queue<(String, int)>();
    queue.add((sourceMachineCode, 0));

    while (queue.isNotEmpty) {
      final (node, depth) = queue.removeFirst();
      for (final next in forward[node] ?? const <String>[]) {
        if (visitedDown.add(next)) {
          if (depth == 0) {
            direct.add(next);
          } else {
            indirect.add(next);
          }
          queue.add((next, depth + 1));
        }
      }
    }

    // DFS upstream to detect backpressure / starved-upstream blocking.
    final upstreamBlocked = <String>[];
    final visitedUp = <String>{sourceMachineCode};
    void dfsUp(String node) {
      for (final prev in reverse[node] ?? const <String>[]) {
        if (visitedUp.add(prev)) {
          upstreamBlocked.add(prev);
          dfsUp(prev);
        }
      }
    }
    dfsUp(sourceMachineCode);

    // Topological sort (Kahn's algorithm) across primary production flow.
    final topoOrder = _topologicalSort(machines, forward);

    // Identify impacted jobs & orders.
    final affectedMachineSet = {sourceMachineCode, ...direct, ...indirect};
    final blockedJobs = <String>[];
    final affectedOrderSet = <String>{};

    for (final op in operations) {
      if (op.status == 'completed') continue;
      if (affectedMachineSet.contains(op.assignedMachineCode)) {
        blockedJobs.add('${op.orderCode}:${op.operationName} (${op.assignedMachineCode})');
        affectedOrderSet.add(op.orderCode);
      }
    }
    for (final o in orders) {
      if (o.status != 'completed' &&
          (o.affectedByMachine == sourceMachineCode || affectedOrderSet.contains(o.orderCode))) {
        affectedOrderSet.add(o.orderCode);
      }
    }

    // Check inventory constraints / shortages.
    final missingParts = <String>[];
    for (final item in inventory) {
      final freeQty = item.availableQty - item.reservedQty;
      final compatible = item.compatibleMachines.split(',').map((s) => s.trim()).toSet();
      if ((compatible.contains(sourceMachineCode) || item.sku == requiredPartSku) &&
          freeQty <= 0) {
        missingParts.add('${item.sku} (${item.name}: 0 free, lead ${item.leadTimeMinutes}m)');
      } else if (freeQty < item.minThreshold && compatible.contains(sourceMachineCode)) {
        missingParts.add('${item.sku} (LOW STOCK: $freeQty free < min ${item.minThreshold})');
      }
    }

    // Detect bottlenecks (queue >= 3 or capacity ratio < 0.7).
    final bottlenecks = <String>[];
    for (final m in machines) {
      final capRatio = m.processingCapacity <= 0 ? 1.0 : m.currentCapacity / m.processingCapacity;
      if (m.queueLength >= 3 || capRatio < 0.7 || m.status == 'critical' || m.status == 'failed') {
        bottlenecks.add(
          '${m.machineCode} (Q=${m.queueLength}, cap ${(capRatio * 100).round()}%, ${m.status})',
        );
      }
    }

    final affectedOrders = affectedOrderSet.toList()..sort();
    final summary =
        '$sourceMachineCode disruption affects ${direct.length} direct and ${indirect.length} indirect downstream stations, '
        'exposing ${affectedOrders.length} order(s) and ${blockedJobs.length} queued operation(s). '
        '${backupRoutes.isEmpty ? "No healthy backup route detected." : "${backupRoutes.length} backup route(s) available."}';

    return ImpactGraphResultDto(
      sourceMachineCode: sourceMachineCode,
      directlyAffected: direct,
      indirectlyAffected: indirect,
      upstreamBlocked: upstreamBlocked,
      blockedJobs: blockedJobs,
      affectedOrders: affectedOrders,
      missingParts: missingParts,
      bottlenecks: bottlenecks,
      alternativeRoutes: backupRoutes,
      topologicalOrder: topoOrder,
      summary: summary,
    );
  }

  static List<String> _topologicalSort(
    List<Machine> machines,
    Map<String, List<String>> forward,
  ) {
    final inDegree = <String, int>{for (final m in machines) m.machineCode: 0};
    for (final entry in forward.entries) {
      for (final next in entry.value) {
        inDegree[next] = (inDegree[next] ?? 0) + 1;
      }
    }
    final q = Queue<String>();
    for (final entry in inDegree.entries) {
      if (entry.value == 0) q.add(entry.key);
    }
    final result = <String>[];
    while (q.isNotEmpty) {
      final u = q.removeFirst();
      result.add(u);
      for (final v in forward[u] ?? const <String>[]) {
        inDegree[v] = (inDegree[v] ?? 1) - 1;
        if (inDegree[v] == 0) q.add(v);
      }
    }
    // Append any nodes left (safety for cycles).
    for (final m in machines) {
      if (!result.contains(m.machineCode)) result.add(m.machineCode);
    }
    return result;
  }
}
