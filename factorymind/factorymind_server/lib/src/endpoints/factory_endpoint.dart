import 'dart:convert';
import 'package:serverpod/serverpod.dart' hide Factory;
import '../agents/llm_adapter.dart';
import '../generated/protocol.dart';
import '../optimization/recovery_optimizer.dart';
import '../services/factory_service.dart';
import '../services/session_service.dart';
import '../simulation/impact_graph.dart';

/// Typed Serverpod RPC Endpoint exposing all FactoryMind operations with
/// strict session isolation, validation, and supervisor authorization gates.
class FactoryEndpoint extends Endpoint {
  /// Creates or resumes an isolated judge demo session.
  Future<SessionBootstrapDto> bootstrapSession(
    Session session,
    String? existingToken,
    String? displayLabel,
  ) async {
    final (demoSession, rawToken) = await SessionIsolationService.getOrCreateSession(
      session,
      existingToken: existingToken,
      displayLabel: displayLabel,
    );
    final factory = await Factory.db.findById(session, demoSession.factoryId);
    final aiStatus = LlmAdapter.status(
      session,
      factoryLlmEnabled: factory?.llmEnabled ?? true,
    );
    return SessionBootstrapDto(
      sessionToken: rawToken,
      factoryId: demoSession.factoryId,
      factoryCode: factory?.code ?? 'FM-LINE-A',
      displayLabel: demoSession.displayLabel,
      activeRole: demoSession.activeRole,
      aiStatus: aiStatus,
    );
  }

  /// Returns a consolidated, zero-N+1 snapshot for the dashboard & views.
  Future<DashboardSnapshotDto> getDashboard(
    Session session,
    String sessionToken,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    return FactoryService.buildDashboard(session, ds.factoryId);
  }

  /// Fetches downsampled telemetry history for a specific machine (or all).
  Future<List<TelemetryReading>> getTelemetry(
    Session session,
    String sessionToken,
    String machineCode,
    int limit,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final bounded = limit.clamp(10, 120);
    return TelemetryReading.db.find(
      session,
      where: (t) => t.factoryId.equals(ds.factoryId) & t.machineCode.equals(machineCode),
      orderBy: (t) => t.simTick.desc(),
      limit: bounded,
    ).then((list) => list.reversed.toList());
  }

  /// Advances the discrete-event factory simulation clock.
  Future<DashboardSnapshotDto> stepSimulation(
    Session session,
    String sessionToken,
    int ticks,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    return FactoryService.stepSimulation(session, ds.factoryId, ticks: ticks);
  }

  /// Toggles play/pause, speed multiplier, seed, or LLM assistance preference.
  Future<Factory> updateSettings(
    Session session,
    String sessionToken,
    bool? isRunning,
    double? speedMultiplier,
    int? seed,
    bool? llmEnabled,
    String? activeRole,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final factory = await Factory.db.findById(session, ds.factoryId);
    if (factory == null) throw Exception('Factory not found.');
    if (isRunning != null) factory.isRunning = isRunning;
    if (speedMultiplier != null) factory.speedMultiplier = speedMultiplier.clamp(0.5, 4.0);
    if (seed != null && seed > 0) factory.seed = seed;
    if (llmEnabled != null) factory.llmEnabled = llmEnabled;
    factory.updatedAt = DateTime.now().toUtc();
    await Factory.db.updateRow(session, factory);

    if (activeRole != null && ['supervisor', 'operator', 'viewer'].contains(activeRole)) {
      ds.activeRole = activeRole;
      await DemoSession.db.updateRow(session, ds);
    }
    return factory;
  }

  /// Resets the isolated demo factory cleanly (does NOT touch other visitors).
  Future<DashboardSnapshotDto> resetFactory(
    Session session,
    String sessionToken,
    int? newSeed,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    return FactoryService.resetFactory(session, demoSession: ds, newSeed: newSeed);
  }

  /// Injects a fault into a machine and runs the complete 5-agent workflow.
  Future<ActionResultDto> injectFault(
    Session session,
    String sessionToken,
    String machineCode,
    String faultType,
    bool depletePartForShortage,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    if (!SessionIsolationService.allowExpensiveCall(ds.tokenHash)) {
      return ActionResultDto(
        ok: false,
        code: 'RATE_LIMITED',
        message: 'Please wait a moment before triggering another fault.',
        stateVersion: 0,
      );
    }
    return FactoryService.injectFaultAndRunAgents(
      session,
      factoryId: ds.factoryId,
      machineCode: machineCode.trim().toUpperCase(),
      faultType: faultType.trim(),
      depletePartForShortage: depletePartForShortage,
    );
  }

  /// Launches a one-click hackathon demo scenario.
  Future<ActionResultDto> launchScenario(
    Session session,
    String sessionToken,
    String scenarioKey,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    return FactoryService.launchScenario(
      session,
      factoryId: ds.factoryId,
      scenarioKey: scenarioKey.trim(),
    );
  }

  /// Computes cascading impact graph (BFS/DFS/topological) from any machine node.
  Future<ImpactGraphResultDto> getImpactGraph(
    Session session,
    String sessionToken,
    String sourceMachineCode,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final machines = await Machine.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final deps = await MachineDependency.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final ops = await JobOperation.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final orders = await ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final inv = await InventoryItem.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    return ImpactGraphEngine.analyze(
      sourceMachineCode: sourceMachineCode.trim().toUpperCase(),
      machines: machines,
      dependencies: deps,
      operations: ops,
      orders: orders,
      inventory: inv,
    );
  }

  /// Adjusts normalized scoring weights and re-ranks feasible recovery plans.
  Future<List<RecoveryPlan>> rerankPlans(
    Session session,
    String sessionToken,
    ScoreWeightsDto weights,
    String? incidentCode,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    return FactoryService.updateWeightsAndRerank(
      session,
      factoryId: ds.factoryId,
      weights: weights,
      incidentCode: incidentCode,
    );
  }

  /// Supervisor approval, rejection, revision request, or transactional execution.
  Future<ActionResultDto> submitApprovalDecision(
    Session session,
    String sessionToken,
    String incidentCode,
    String planCode,
    String decision,
    String reason,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    if (!['approved', 'rejected', 'revised'].contains(decision)) {
      return ActionResultDto(
        ok: false,
        code: 'INVALID_DECISION',
        message: 'Decision must be approved, rejected, or revised.',
        stateVersion: 0,
      );
    }
    return FactoryService.decideAndExecuteApproval(
      session,
      factoryId: ds.factoryId,
      incidentCode: incidentCode.trim(),
      planCode: planCode.trim(),
      decision: decision,
      actorName: ds.displayLabel,
      actorRole: ds.activeRole,
      reason: reason.trim(),
    );
  }

  /// Creates a simulated production order and queues its operations.
  Future<ProductionOrder> createOrder(
    Session session,
    String sessionToken,
    String productType,
    int quantity,
    String priority,
    double deadlineMinutes,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    if (productType.trim().isEmpty || quantity <= 0 || quantity > 50000) {
      throw Exception('Valid product type and quantity (1..50,000) required.');
    }
    final factory = await Factory.db.findById(session, ds.factoryId);
    final now = DateTime.now().toUtc();
    final existing = await ProductionOrder.db.find(
      session,
      where: (t) => t.factoryId.equals(ds.factoryId),
    );
    final orderCode = 'ORD-${1001 + existing.length}';
    final batchCode = 'BCH-${1001 + existing.length}A';
    final estDone = (factory?.simMinutes ?? 40.0) + 95.0;

    final order = await ProductionOrder.db.insertRow(
      session,
      ProductionOrder(
        factoryId: ds.factoryId,
        orderCode: orderCode,
        productType: productType.trim(),
        quantity: quantity,
        completedQty: 0,
        priority: ['urgent', 'high', 'normal', 'low'].contains(priority) ? priority : 'normal',
        deadlineMinutes: deadlineMinutes.clamp(60.0, 900.0),
        estimatedCompletionMinutes: estDone,
        currentStage: 'Precision Milling (CNC-01)',
        status: 'pending',
        progressPercent: 0.0,
        isUrgentDemo: priority == 'urgent',
        updatedAt: now,
      ),
    );

    await JobOperation.db.insert(session, [
      JobOperation(factoryId: ds.factoryId, orderCode: orderCode, sequenceIndex: 1, operationName: 'Precision Milling', requiredType: 'milling', assignedMachineCode: 'CNC-01', backupMachineCode: 'CNC-02', durationMinutes: 25, remainingMinutes: 25, status: 'queued', batchCode: batchCode),
      JobOperation(factoryId: ds.factoryId, orderCode: orderCode, sequenceIndex: 2, operationName: 'Drilling Pass', requiredType: 'drilling', assignedMachineCode: 'DRL-01', backupMachineCode: 'CNC-02', durationMinutes: 22, remainingMinutes: 22, status: 'queued', batchCode: batchCode),
      JobOperation(factoryId: ds.factoryId, orderCode: orderCode, sequenceIndex: 3, operationName: 'Final Inspection', requiredType: 'quality', assignedMachineCode: 'QLT-01', backupMachineCode: null, durationMinutes: 14, remainingMinutes: 14, status: 'queued', batchCode: batchCode),
    ]);

    await QualityBatch.db.insertRow(
      session,
      QualityBatch(
        factoryId: ds.factoryId,
        batchCode: batchCode,
        orderCode: orderCode,
        machineCode: 'DRL-01',
        unitCount: quantity,
        riskScore: 10.0,
        status: 'passed',
        updatedAt: now,
      ),
    );

    await AuditEvent.db.insertRow(
      session,
      AuditEvent(
        factoryId: ds.factoryId,
        eventType: 'order_created',
        actor: ds.displayLabel,
        title: 'Created Order $orderCode',
        detail: '${quantity}u $productType ($priority), deadline ${deadlineMinutes.round()}m.',
        simMinutes: factory?.simMinutes ?? 40.0,
        createdAt: now,
      ),
    );
    return order;
  }

  /// Updates an order's priority.
  Future<ProductionOrder> updateOrderPriority(
    Session session,
    String sessionToken,
    String orderCode,
    String priority,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final order = await ProductionOrder.db.findFirstRow(
      session,
      where: (t) => t.factoryId.equals(ds.factoryId) & t.orderCode.equals(orderCode),
    );
    if (order == null) throw Exception('Order not found.');
    order.priority = ['urgent', 'high', 'normal', 'low'].contains(priority) ? priority : order.priority;
    order.updatedAt = DateTime.now().toUtc();
    return ProductionOrder.db.updateRow(session, order);
  }

  /// Restocks or adjusts spare-part quantity (never allowing negative stock).
  Future<InventoryItem> adjustInventoryStock(
    Session session,
    String sessionToken,
    String sku,
    int deltaQty,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((tx) async {
      final item = await InventoryItem.db.findFirstRow(
        session,
        where: (t) => t.factoryId.equals(ds.factoryId) & t.sku.equals(sku),
        transaction: tx,
      );
      if (item == null) throw Exception('SKU $sku not found.');
      final nextQty = item.availableQty + deltaQty;
      if (nextQty < 0) {
        throw Exception('Cannot reduce stock below zero (available: ${item.availableQty}).');
      }
      item.availableQty = nextQty;
      item.updatedAt = now;
      await InventoryItem.db.updateRow(session, item, transaction: tx);
      await AuditEvent.db.insertRow(
        session,
        AuditEvent(
          factoryId: ds.factoryId,
          eventType: 'inventory_updated',
          actor: ds.displayLabel,
          title: 'Stock Adjusted: $sku',
          detail: 'Delta ${deltaQty >= 0 ? "+" : ""}$deltaQty → Available: $nextQty.',
          simMinutes: 0,
          createdAt: now,
        ),
        transaction: tx,
      );
      return item;
    });
    return updated;
  }

  /// Performs simulated quality inspection, quarantine, rework, or release gate check.
  Future<ActionResultDto> updateQualityBatch(
    Session session,
    String sessionToken,
    String batchCode,
    String action, // inspect_pass | quarantine | rework | release
    String note,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final now = DateTime.now().toUtc();
    final batch = await QualityBatch.db.findFirstRow(
      session,
      where: (t) => t.factoryId.equals(ds.factoryId) & t.batchCode.equals(batchCode),
    );
    if (batch == null) {
      return ActionResultDto(ok: false, code: 'NOT_FOUND', message: 'Batch $batchCode not found.', stateVersion: 0);
    }

    // Quality release gate: quarantined / inspectionRequired cannot jump directly to released!
    if (action == 'release' &&
        (batch.status == 'inspectionRequired' || batch.status == 'quarantined' || batch.status == 'rework')) {
      return ActionResultDto(
        ok: false,
        code: 'INSPECTION_REQUIRED',
        message: 'Release blocked: Batch $batchCode is ${batch.status}. Pass simulated inspection before release.',
        stateVersion: 0,
      );
    }

    switch (action) {
      case 'inspect_pass':
        batch.status = 'passed';
        batch.riskScore = (batch.riskScore * 0.25).clamp(2.0, 14.0);
        batch.inspectedBy = ds.displayLabel;
        batch.inspectedAt = now;
        batch.inspectionNote = note.isEmpty ? 'Simulated dimensional & thermal check PASSED.' : note;
        break;
      case 'quarantine':
        batch.status = 'quarantined';
        batch.flaggedReason = note.isEmpty ? 'Manual supervisor quarantine hold.' : note;
        break;
      case 'rework':
        batch.status = 'rework';
        batch.inspectionNote = note.isEmpty ? 'Assigned to rework queue.' : note;
        break;
      case 'release':
        batch.status = 'released';
        batch.inspectionNote = note.isEmpty ? 'Batch cleared & released for packaging.' : note;
        break;
      default:
        return ActionResultDto(ok: false, code: 'INVALID_ACTION', message: 'Unsupported quality action.', stateVersion: 0);
    }
    batch.updatedAt = now;
    await QualityBatch.db.updateRow(session, batch);

    await AuditEvent.db.insertRow(
      session,
      AuditEvent(
        factoryId: ds.factoryId,
        eventType: 'quality_decision',
        actor: ds.displayLabel,
        title: 'Quality Action: $batchCode → ${batch.status}',
        detail: batch.inspectionNote ?? batch.flaggedReason ?? 'Updated.',
        evidenceJson: jsonEncode({'batchCode': batchCode, 'status': batch.status, 'riskScore': batch.riskScore}),
        simMinutes: 0,
        createdAt: now,
      ),
    );
    return ActionResultDto(
      ok: true,
      code: 'QUALITY_UPDATED',
      message: 'Batch $batchCode status updated to ${batch.status}.',
      stateVersion: 0,
    );
  }

  /// Paginated, filterable audit event query.
  Future<List<AuditEvent>> getAuditEvents(
    Session session,
    String sessionToken,
    String? eventType,
    String? incidentCode,
    int limit,
    int offset,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final bounded = limit.clamp(1, 100);
    return AuditEvent.db.find(
      session,
      where: (t) {
        Expression expr = t.factoryId.equals(ds.factoryId);
        if (eventType != null && eventType.trim().isNotEmpty && eventType != 'all') {
          expr = expr & t.eventType.equals(eventType.trim());
        }
        if (incidentCode != null && incidentCode.trim().isNotEmpty) {
          expr = expr & t.incidentCode.equals(incidentCode.trim());
        }
        return expr;
      },
      orderBy: (t) => t.id.desc(),
      limit: bounded,
      offset: offset.clamp(0, 5000),
    );
  }

  /// Runs identical seeded 3-strategy evaluation benchmark (Reactive vs Fixed-Rule vs FactoryMind).
  Future<EvaluationReportDto> runEvaluationBenchmark(
    Session session,
    String sessionToken,
    String scenarioKey,
  ) async {
    final ds = await SessionIsolationService.requireSession(session, sessionToken);
    final factory = await Factory.db.findById(session, ds.factoryId);
    if (factory == null) throw Exception('Factory not found.');

    final machines = await Machine.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final deps = await MachineDependency.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final orders = await ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final ops = await JobOperation.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final inv = await InventoryItem.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));
    final batches = await QualityBatch.db.find(session, where: (t) => t.factoryId.equals(ds.factoryId));

    final (target, fault) = switch (scenarioKey) {
      'spare_shortage_replan' => ('DRL-01', 'vibration'),
      'conveyor_blockage' => ('CNV-01', 'conveyor_blockage'),
      'quality_excursion' => ('WLD-01', 'quality_failure'),
      _ => ('DRL-01', 'overheating'),
    };

    final report = RecoveryOptimizer.runBenchmark(
      factory: factory,
      machines: machines,
      dependencies: deps,
      orders: orders,
      operations: ops,
      inventory: inv,
      qualityBatches: batches,
      scenarioKey: scenarioKey,
      targetMachine: target,
      faultType: fault,
    );

    await SimulationRun.db.insert(session, report.runs);
    await AuditEvent.db.insertRow(
      session,
      AuditEvent(
        factoryId: ds.factoryId,
        eventType: 'benchmark_completed',
        actor: 'Evaluation Engine',
        title: '3-Strategy Benchmark Completed ($scenarioKey)',
        detail: report.summary,
        simMinutes: factory.simMinutes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return report;
  }

  /// Lightweight health probe for Serverpod Cloud verification.
  Future<AiStatusDto> getHealth(Session session) async {
    return LlmAdapter.status(session, factoryLlmEnabled: true);
  }
}
