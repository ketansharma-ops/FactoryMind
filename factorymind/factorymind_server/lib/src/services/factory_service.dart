import 'dart:convert';
import 'dart:math' as math;
import 'package:serverpod/serverpod.dart' hide Factory;
import '../agents/agent_orchestrator.dart';
import '../agents/llm_adapter.dart';
import '../generated/protocol.dart';
import '../optimization/recovery_optimizer.dart';
import '../simulation/factory_simulator.dart';
import '../simulation/impact_graph.dart';
import '../simulation/seed_factory.dart';

/// Transactional backend service coordinating simulation state, incidents,
/// 5-agent orchestration, counterfactual evaluation, approvals, execution,
/// verification, inventory, orders, quality gates, and append-only audits.
class FactoryService {
  static Future<DashboardSnapshotDto> buildDashboard(
    Session session,
    int factoryId,
  ) async {
    final factory = await Factory.db.findById(session, factoryId);
    if (factory == null) throw Exception('Factory $factoryId not found.');

    // Fetch all session-scoped slices in parallel (no N+1 loops).
    final results = await Future.wait([
      Machine.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id),
      MachineDependency.db.find(session, where: (t) => t.factoryId.equals(factoryId)),
      ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id),
      JobOperation.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.sequenceIndex),
      InventoryItem.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id),
      MaintenanceTicket.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 30),
      Incident.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 25),
      AgentRun.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 1),
      RecoveryPlan.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 30),
      SimulationRun.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 30),
      Approval.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 30),
      QualityBatch.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id),
      AuditEvent.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc(), limit: 40),
    ]);

    final machines = results[0] as List<Machine>;
    final deps = results[1] as List<MachineDependency>;
    final orders = results[2] as List<ProductionOrder>;
    final ops = results[3] as List<JobOperation>;
    final inventory = results[4] as List<InventoryItem>;
    final tickets = results[5] as List<MaintenanceTicket>;
    final incidents = results[6] as List<Incident>;
    final latestRuns = results[7] as List<AgentRun>;
    final allPlans = results[8] as List<RecoveryPlan>;
    final simRuns = results[9] as List<SimulationRun>;
    final approvals = results[10] as List<Approval>;
    final batches = results[11] as List<QualityBatch>;
    final auditEvents = results[12] as List<AuditEvent>;

    final latestAgentRun = latestRuns.isNotEmpty ? latestRuns.first : null;
    final latestAgentResults = latestAgentRun == null
        ? <AgentResult>[]
        : await AgentResult.db.find(
            session,
            where: (t) =>
                t.factoryId.equals(factoryId) &
                t.orchestratorRunId.equals(latestAgentRun.orchestratorRunId),
            orderBy: (t) => t.agentIndex,
          );

    // Filter plans to the latest active incident if present so rankings stay crisp.
    final latestIncidentCode = incidents.isNotEmpty ? incidents.first.incidentCode : null;
    final activePlans = latestIncidentCode == null
        ? <RecoveryPlan>[]
        : allPlans
            .where((p) => p.incidentCode == latestIncidentCode)
            .toList()
          ..sort((a, b) => a.rankOrder.compareTo(b.rankOrder));

    // Compute live KPIs strictly from database state (never hardcoded).
    final operational = machines.where((m) => m.status == 'healthy').length;
    final atRisk = machines.where((m) => m.status != 'healthy').length;
    final activeIncidents = incidents
        .where((i) => i.status != 'resolved' && i.status != 'failed')
        .length;
    final pendingApprovals = approvals.where((a) => a.decision == 'pending').length;
    final ordersAtRisk = orders
        .where((o) => o.status == 'atRisk' || o.status == 'delayed' || o.status == 'paused')
        .length;
    final totalDowntime = machines.fold<double>(0.0, (s, m) => s + m.downtimeMinutes);
    final avgHealth = machines.isEmpty
        ? 0.0
        : machines.fold<double>(0.0, (s, m) => s + m.healthScore) / machines.length;
    final totalEnergy = machines.fold<double>(0.0, (s, m) => s + m.energyKw);
    final avgCapRatio = machines.isEmpty
        ? 0.0
        : machines.fold<double>(
                0.0,
                (s, m) => s + (m.processingCapacity <= 0 ? 0.0 : m.currentCapacity / m.processingCapacity),
              ) /
            machines.length;
    final throughput = ((avgCapRatio * 96.0) * 10).roundToDouble() / 10.0;

    return DashboardSnapshotDto(
      factoryState: factory,
      machines: machines,
      dependencies: deps,
      orders: orders,
      jobOperations: ops,
      inventoryItems: inventory,
      maintenanceTickets: tickets,
      incidents: incidents,
      latestAgentRun: latestAgentRun,
      latestAgentResults: latestAgentResults,
      recoveryPlans: activePlans.isNotEmpty ? activePlans : allPlans,
      simulationRuns: simRuns,
      approvals: approvals,
      qualityBatches: batches,
      recentAuditEvents: auditEvents,
      aiStatus: LlmAdapter.status(session, factoryLlmEnabled: factory.llmEnabled),
      operationalCount: operational,
      atRiskCount: atRisk,
      activeIncidentCount: activeIncidents,
      pendingApprovalCount: pendingApprovals,
      ordersAtRiskCount: ordersAtRisk,
      totalDowntimeMin: (totalDowntime * 10).roundToDouble() / 10.0,
      factoryHealthAvg: (avgHealth * 10).roundToDouble() / 10.0,
      totalEnergyKw: (totalEnergy * 10).roundToDouble() / 10.0,
      throughputUnitsPerHr: throughput,
    );
  }

  /// Advances the discrete-event factory simulation by [ticks] (bounded 1..10).
  static Future<DashboardSnapshotDto> stepSimulation(
    Session session,
    int factoryId, {
    int ticks = 1,
  }) async {
    final bounded = ticks.clamp(1, 10);
    final factory = await Factory.db.findById(session, factoryId);
    if (factory == null) throw Exception('Factory not found.');

    final machines = await Machine.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final orders = await ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final ops = await JobOperation.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final batches = await QualityBatch.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final recentRows = await TelemetryReading.db.find(
      session,
      where: (t) => t.factoryId.equals(factoryId) & (t.simTick >= math.max(0, factory.simTick - 16)),
      orderBy: (t) => t.simTick,
    );

    final tempsByM = <String, List<double>>{};
    final vibsByM = <String, List<double>>{};
    for (final r in recentRows) {
      tempsByM.putIfAbsent(r.machineCode, () => []).add(r.temperature);
      vibsByM.putIfAbsent(r.machineCode, () => []).add(r.vibration);
    }

    final newReadings = <TelemetryReading>[];
    for (var i = 0; i < bounded; i++) {
      final res = FactorySimulator.step(
        factory: factory,
        machines: machines,
        orders: orders,
        operations: ops,
        qualityBatches: batches,
        recentTempsByMachine: tempsByM,
        recentVibsByMachine: vibsByM,
        recordTelemetry: true,
      );
      newReadings.addAll(res.newReadings);
      for (final r in res.newReadings) {
        tempsByM.putIfAbsent(r.machineCode, () => []).add(r.temperature);
        vibsByM.putIfAbsent(r.machineCode, () => []).add(r.vibration);
      }
    }

    await session.db.transaction((tx) async {
      await Factory.db.updateRow(session, factory, transaction: tx);
      await Machine.db.update(session, machines, transaction: tx);
      await ProductionOrder.db.update(session, orders, transaction: tx);
      await JobOperation.db.update(session, ops, transaction: tx);
      await QualityBatch.db.update(session, batches, transaction: tx);
      if (newReadings.isNotEmpty) {
        await TelemetryReading.db.insert(session, newReadings, transaction: tx);
      }
    });

    return buildDashboard(session, factoryId);
  }

  /// Injects a fault into a machine, updates cascading impact, runs the 5 agents,
  /// generates & simulates recovery plans, and creates a pending supervisor approval.
  /// Also invalidates any stale pending approvals if stateVersion advances!
  static Future<ActionResultDto> injectFaultAndRunAgents(
    Session session, {
    required int factoryId,
    required String machineCode,
    required String faultType,
    String? scenarioKey,
    bool depletePartForShortage = false,
  }) async {
    final now = DateTime.now().toUtc();
    final factory = await Factory.db.findById(session, factoryId);
    if (factory == null) throw Exception('Factory not found.');

    final machines = await Machine.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final target = machines.cast<Machine?>().firstWhere(
          (m) => m?.machineCode == machineCode,
          orElse: () => null,
        );
    if (target == null) {
      return ActionResultDto(
        ok: false,
        code: 'MACHINE_NOT_FOUND',
        message: 'Unknown machine code: $machineCode',
        stateVersion: factory.stateVersion,
      );
    }

    final deps = await MachineDependency.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final orders = await ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final ops = await JobOperation.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final inventory = await InventoryItem.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final tickets = await MaintenanceTicket.db.find(session, where: (t) => t.factoryId.equals(factoryId), orderBy: (t) => t.id.desc());
    final batches = await QualityBatch.db.find(session, where: (t) => t.factoryId.equals(factoryId));
    final recentTelemetry = await TelemetryReading.db.find(
      session,
      where: (t) => t.factoryId.equals(factoryId) & (t.simTick >= math.max(0, factory.simTick - 20)),
      orderBy: (t) => t.simTick,
    );

    // Apply fault physics directly to target machine.
    FactorySimulator.applyFault(target, faultType, severityBoost: 1.05);
    factory.stateVersion += 1;
    factory.activeScenarioKey = scenarioKey ?? faultType;
    factory.updatedAt = now;

    // Optional spare-part shortage simulation (depletes primary SKU for re-planning test).
    final partSku = defaultPartSkuForMachine(machineCode, faultType);
    if (depletePartForShortage || faultType == 'spare_shortage') {
      for (final item in inventory) {
        if (item.sku == partSku) {
          item.availableQty = 0;
          item.reservedQty = 0;
          item.updatedAt = now;
          await InventoryItem.db.updateRow(session, item);
        }
      }
    }

    // Advance 1 tick so telemetry & downstream order ETAs reflect the fault immediately.
    final tempsByM = <String, List<double>>{};
    final vibsByM = <String, List<double>>{};
    for (final r in recentTelemetry) {
      tempsByM.putIfAbsent(r.machineCode, () => []).add(r.temperature);
      vibsByM.putIfAbsent(r.machineCode, () => []).add(r.vibration);
    }
    final tickRes = FactorySimulator.step(
      factory: factory,
      machines: machines,
      orders: orders,
      operations: ops,
      qualityBatches: batches,
      recentTempsByMachine: tempsByM,
      recentVibsByMachine: vibsByM,
      recordTelemetry: true,
    );

    // Flag any quality batch actively tied to the faulted machine.
    final flaggedCodes = <String>[];
    for (final b in batches) {
      if (b.machineCode == machineCode || (target.currentJobId?.contains(b.orderCode) ?? false)) {
        b.riskScore = math.max(b.riskScore, target.riskScore * 0.9);
        if (b.status == 'passed' || b.status == 'released') {
          b.status = faultType == 'quality_failure' ? 'quarantined' : 'inspectionRequired';
          b.flaggedReason = 'Exposed to ${target.machineCode} $faultType fault';
          b.updatedAt = now;
        }
        flaggedCodes.add(b.batchCode);
      }
    }

    // Invalidate any prior unexecuted pending/approved approvals because stateVersion changed!
    final existingApprovals = await Approval.db.find(
      session,
      where: (t) =>
          t.factoryId.equals(factoryId) &
          (t.decision.equals('pending') | (t.decision.equals('approved') & t.isExecuted.equals(false))),
    );
    for (final a in existingApprovals) {
      a.decision = 'invalidated';
      a.reason = 'Invalidated by new fault on $machineCode ($faultType) — state v${factory.stateVersion}. Re-planning triggered.';
      a.decidedAt = now;
    }

    // Compute cascading impact graph.
    final impact = ImpactGraphEngine.analyze(
      sourceMachineCode: machineCode,
      machines: machines,
      dependencies: deps,
      operations: ops,
      orders: orders,
      inventory: inventory,
      requiredPartSku: partSku,
    );

    final incCode = 'INC-${100 + factory.stateVersion}-${now.millisecondsSinceEpoch % 1000}';
    final spec = kFaultSpecs[faultType] ?? kFaultSpecs['overheating']!;
    final incident = Incident(
      factoryId: factoryId,
      incidentCode: incCode,
      machineCode: machineCode,
      faultType: faultType,
      severity: target.status == 'failed' ? 'failed' : (target.status == 'warning' ? 'warning' : 'critical'),
      title: '${spec.label} on $machineCode',
      description: impact.summary,
      status: 'investigating',
      stateVersionAtCreate: factory.stateVersion,
      impactedMachinesJson: jsonEncode([...impact.directlyAffected, ...impact.indirectlyAffected]),
      impactedOrdersJson: jsonEncode(impact.affectedOrders),
      impactedBatchesJson: jsonEncode(flaggedCodes),
      aiModeUsed: LlmAdapter.status(session, factoryLlmEnabled: factory.llmEnabled).mode,
      scenarioKey: scenarioKey,
      detectedAtSimMin: factory.simMinutes,
      createdAt: now,
      updatedAt: now,
    );

    // Run 5-agent orchestrator + counterfactual recovery optimization.
    final outcome = await AgentOrchestrator.runForIncident(
      session: session,
      factory: factory,
      incident: incident,
      machines: machines,
      dependencies: deps,
      orders: orders,
      operations: ops,
      inventory: inventory,
      maintenanceHistory: tickets,
      qualityBatches: batches,
      recentTelemetry: [...recentTelemetry, ...tickRes.newReadings],
    );

    incident.aiModeUsed = outcome.agentRun.aiMode;
    incident.status = outcome.optimization.recommendedPlan != null
        ? 'awaitingApproval'
        : 'failed';
    incident.updatedAt = DateTime.now().toUtc();

    final rec = outcome.optimization.recommendedPlan;
    final approvalRow = rec == null
        ? null
        : Approval(
            factoryId: factoryId,
            incidentCode: incCode,
            planCode: rec.planCode,
            executionKey: 'EXEC-${factory.code}-$incCode-${rec.planCode}-v${factory.stateVersion}',
            decision: 'pending',
            actorName: 'Awaiting Supervisor',
            actorRole: 'supervisor',
            reason: 'Disruptive recovery action requires explicit supervisor approval before modifying simulated factory.',
            stateVersionApproved: factory.stateVersion,
            isExecuted: false,
            createdAt: now,
          );

    // Persist everything atomically in one transaction.
    await session.db.transaction((tx) async {
      await Factory.db.updateRow(session, factory, transaction: tx);
      await Machine.db.update(session, machines, transaction: tx);
      await ProductionOrder.db.update(session, orders, transaction: tx);
      await JobOperation.db.update(session, ops, transaction: tx);
      await QualityBatch.db.update(session, batches, transaction: tx);
      if (tickRes.newReadings.isNotEmpty) {
        await TelemetryReading.db.insert(session, tickRes.newReadings, transaction: tx);
      }
      if (existingApprovals.isNotEmpty) {
        await Approval.db.update(session, existingApprovals, transaction: tx);
      }
      await Incident.db.insertRow(session, incident, transaction: tx);
      await AgentRun.db.insertRow(session, outcome.agentRun, transaction: tx);
      await AgentResult.db.insert(session, outcome.agentResults, transaction: tx);
      await RecoveryPlan.db.insert(session, outcome.optimization.plans, transaction: tx);
      await SimulationRun.db.insert(session, outcome.optimization.simulationRuns, transaction: tx);
      await SimulationMetric.db.insert(session, outcome.optimization.simulationMetrics, transaction: tx);
      if (approvalRow != null) {
        await Approval.db.insertRow(session, approvalRow, transaction: tx);
      }
      await AuditEvent.db.insert(
        session,
        [
          AuditEvent(
            factoryId: factoryId,
            incidentCode: incCode,
            eventType: 'fault_injected',
            actor: 'Simulator / User',
            title: 'Fault Injected: ${spec.label} ($machineCode)',
            detail: 'Temp ${target.temperature}°C, Vib ${target.vibration} mm/s, Risk ${target.riskScore}/100. State v${factory.stateVersion}.',
            evidenceJson: jsonEncode({'machine': machineCode, 'faultType': faultType, 'shortage': depletePartForShortage}),
            simMinutes: factory.simMinutes,
            createdAt: now,
          ),
          if (existingApprovals.isNotEmpty)
            AuditEvent(
              factoryId: factoryId,
              incidentCode: incCode,
              eventType: 'replanning_triggered',
              actor: 'Orchestrator',
              title: 'Prior Approval Invalidated — Re-Planning',
              detail: '${existingApprovals.length} pending/unexecuted approval(s) invalidated because factory state moved to v${factory.stateVersion}.',
              evidenceJson: null,
              simMinutes: factory.simMinutes,
              createdAt: now,
            ),
          AuditEvent(
            factoryId: factoryId,
            incidentCode: incCode,
            eventType: 'agent_run_completed',
            actor: '5-Agent Orchestrator (${outcome.agentRun.aiMode})',
            title: 'Agent Investigation & Counterfactuals Complete',
            detail: outcome.agentRun.summary,
            evidenceJson: jsonEncode({
              'orchestratorRunId': outcome.agentRun.orchestratorRunId,
              'recommendedPlan': rec?.planCode,
              'plansEvaluated': outcome.optimization.plans.length,
            }),
            simMinutes: factory.simMinutes,
            createdAt: now,
          ),
        ],
        transaction: tx,
      );
    });

    return ActionResultDto(
      ok: true,
      code: 'INCIDENT_CREATED',
      message: 'Incident $incCode detected on $machineCode. All 5 agents completed; ${outcome.optimization.plans.length} plans simulated.',
      stateVersion: factory.stateVersion,
      incidentCode: incCode,
      planCode: rec?.planCode,
    );
  }

  /// Launches any of the preset one-click hackathon judge scenarios.
  static Future<ActionResultDto> launchScenario(
    Session session, {
    required int factoryId,
    required String scenarioKey,
  }) async {
    switch (scenarioKey) {
      case 'drl01_overheat':
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'DRL-01',
          faultType: 'overheating',
          scenarioKey: scenarioKey,
        );
      case 'spare_shortage_replan':
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'DRL-01',
          faultType: 'vibration',
          scenarioKey: scenarioKey,
          depletePartForShortage: true,
        );
      case 'backup_failure':
        await injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'CNC-01',
          faultType: 'breakdown',
          scenarioKey: scenarioKey,
        );
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'CNC-02',
          faultType: 'backup_failure',
          scenarioKey: scenarioKey,
        );
      case 'conveyor_blockage':
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'CNV-01',
          faultType: 'conveyor_blockage',
          scenarioKey: scenarioKey,
        );
      case 'quality_excursion':
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'WLD-01',
          faultType: 'quality_failure',
          scenarioKey: scenarioKey,
        );
      case 'multi_fault':
        await injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'DRL-01',
          faultType: 'overheating',
          scenarioKey: scenarioKey,
        );
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'PCK-01',
          faultType: 'vibration',
          scenarioKey: scenarioKey,
        );
      default:
        return injectFaultAndRunAgents(
          session,
          factoryId: factoryId,
          machineCode: 'DRL-01',
          faultType: 'overheating',
          scenarioKey: 'drl01_overheat',
        );
    }
  }

  /// Processes supervisor decision (`approved`, `rejected`, or `revised`) and
  /// transactionally executes approved feasible plans with idempotency, stale-state
  /// verification, non-negative inventory checks, and recovery verification.
  static Future<ActionResultDto> decideAndExecuteApproval(
    Session session, {
    required int factoryId,
    required String incidentCode,
    required String planCode,
    required String decision, // approved | rejected | revised
    required String actorName,
    required String actorRole,
    required String reason,
  }) async {
    if (actorRole != 'supervisor') {
      return ActionResultDto(
        ok: false,
        code: 'FORBIDDEN',
        message: 'Only supervisors can approve, reject, or execute recovery plans.',
        stateVersion: 0,
      );
    }
    final now = DateTime.now().toUtc();
    final factory = await Factory.db.findById(session, factoryId);
    if (factory == null) throw Exception('Factory not found.');

    final incident = await Incident.db.findFirstRow(
      session,
      where: (t) => t.factoryId.equals(factoryId) & t.incidentCode.equals(incidentCode),
    );
    final plan = await RecoveryPlan.db.findFirstRow(
      session,
      where: (t) => t.factoryId.equals(factoryId) & t.planCode.equals(planCode),
    );
    if (incident == null || plan == null) {
      return ActionResultDto(
        ok: false,
        code: 'NOT_FOUND',
        message: 'Incident or recovery plan not found in this session.',
        stateVersion: factory.stateVersion,
      );
    }

    // Idempotency check: prevent duplicate execution of the exact same plan version.
    final execKey = 'EXEC-${factory.code}-$incidentCode-$planCode-v${factory.stateVersion}';
    final priorExecuted = await Approval.db.findFirstRow(
      session,
      where: (t) =>
          t.factoryId.equals(factoryId) &
          t.incidentCode.equals(incidentCode) &
          t.planCode.equals(planCode) &
          t.isExecuted.equals(true),
    );
    if (priorExecuted != null) {
      return ActionResultDto(
        ok: true,
        code: 'ALREADY_EXECUTED',
        message: 'Plan $planCode was already executed idempotently. Duplicate execution skipped.',
        stateVersion: factory.stateVersion,
        incidentCode: incidentCode,
        planCode: planCode,
      );
    }

    // Reject or request revised plan.
    if (decision == 'rejected' || decision == 'revised') {
      final newStatus = decision == 'revised' ? 'rePlanning' : 'rejected';
      incident.status = newStatus;
      incident.updatedAt = now;
      await session.db.transaction((tx) async {
        await Incident.db.updateRow(session, incident, transaction: tx);
        final existing = await Approval.db.findFirstRow(
          session,
          where: (t) => t.factoryId.equals(factoryId) & t.incidentCode.equals(incidentCode) & t.decision.equals('pending'),
          transaction: tx,
        );
        if (existing != null) {
          existing.decision = decision;
          existing.actorName = actorName;
          existing.reason = reason.isEmpty ? 'Decision recorded by supervisor' : reason;
          existing.decidedAt = now;
          await Approval.db.updateRow(session, existing, transaction: tx);
        }
        await AuditEvent.db.insertRow(
          session,
          AuditEvent(
            factoryId: factoryId,
            incidentCode: incidentCode,
            eventType: decision == 'revised' ? 'replanning_requested' : 'approval_rejected',
            actor: actorName,
            title: decision == 'revised' ? 'Revised Plan Requested' : 'Recovery Plan Rejected',
            detail: 'Plan $planCode: ${reason.isEmpty ? "No reason entered" : reason}.',
            evidenceJson: null,
            simMinutes: factory.simMinutes,
            createdAt: now,
          ),
          transaction: tx,
        );
      });
      return ActionResultDto(
        ok: true,
        code: decision.toUpperCase(),
        message: decision == 'revised'
            ? 'Marked $incidentCode for re-planning. Adjust weights or re-run agents.'
            : 'Plan $planCode rejected. Active factory unchanged.',
        stateVersion: factory.stateVersion,
        incidentCode: incidentCode,
        planCode: planCode,
      );
    }

    // Hard check 1: Never execute an infeasible plan!
    if (!plan.isFeasible) {
      return ActionResultDto(
        ok: false,
        code: 'INFEASIBLE_PLAN',
        message: 'Blocked execution: Plan $planCode violates hard constraints (${plan.infeasibilityReasonsJson}).',
        stateVersion: factory.stateVersion,
        incidentCode: incidentCode,
        planCode: planCode,
      );
    }

    // Hard check 2: Stale plan / stateVersion mismatch check!
    if (plan.stateVersionSnapshot != factory.stateVersion) {
      incident.status = 'rePlanning';
      incident.updatedAt = now;
      await Incident.db.updateRow(session, incident);
      await AuditEvent.db.insertRow(
        session,
        AuditEvent(
          factoryId: factoryId,
          incidentCode: incidentCode,
          eventType: 'stale_plan_blocked',
          actor: 'Safety Gate',
          title: 'Stale Plan Blocked — Re-Planning Required',
          detail: 'Plan $planCode was computed at state v${plan.stateVersionSnapshot}, but factory is now at v${factory.stateVersion}.',
          evidenceJson: null,
          simMinutes: factory.simMinutes,
          createdAt: now,
        ),
      );
      return ActionResultDto(
        ok: false,
        code: 'STALE_STATE',
        message: 'Factory state changed (v${plan.stateVersionSnapshot} → v${factory.stateVersion}). Execution halted — re-plan required.',
        stateVersion: factory.stateVersion,
        incidentCode: incidentCode,
        planCode: planCode,
      );
    }

    // Execute transactionally with non-negative inventory assertion & verification!
    final txOutcome = await session.db.transaction((tx) async {
      final machines = await Machine.db.find(session, where: (t) => t.factoryId.equals(factoryId), transaction: tx);
      final inventory = await InventoryItem.db.find(session, where: (t) => t.factoryId.equals(factoryId), transaction: tx);
      final ops = await JobOperation.db.find(session, where: (t) => t.factoryId.equals(factoryId), transaction: tx);
      final orders = await ProductionOrder.db.find(session, where: (t) => t.factoryId.equals(factoryId), transaction: tx);
      final batches = await QualityBatch.db.find(session, where: (t) => t.factoryId.equals(factoryId), transaction: tx);

      // Reserve spare part if required (prevent negative inventory!).
      if (plan.requiredPartSku != null && plan.requiredPartQty > 0) {
        final item = inventory.cast<InventoryItem?>().firstWhere(
              (i) => i?.sku == plan.requiredPartSku,
              orElse: () => null,
            );
        if (item == null || (item.availableQty - item.reservedQty) < plan.requiredPartQty) {
          return (
            ok: false,
            code: 'INSUFFICIENT_STOCK',
            message: 'Execution blocked: ${plan.requiredPartSku} stock dropped below required qty ${plan.requiredPartQty}. Re-plan required.',
          );
        }
        item.reservedQty += plan.requiredPartQty;
        item.availableQty -= plan.requiredPartQty;
        if (item.availableQty < 0) {
          throw Exception('Inventory invariant violation prevented negative stock.');
        }
        item.reservedQty = math.max(0, item.reservedQty - plan.requiredPartQty);
        item.updatedAt = now;
        await InventoryItem.db.updateRow(session, item, transaction: tx);
      }

      // Apply target machine recovery actions.
      final target = machines.cast<Machine?>().firstWhere(
            (m) => m?.machineCode == plan.targetMachineCode,
            orElse: () => null,
          );
      if (target != null) {
        if (plan.strategyType == 'repair' ||
            plan.strategyType == 'combined' ||
            plan.strategyType == 'reallocate') {
          target.activeFaultType = null;
          target.status = 'healthy';
          target.temperature = target.nominalTemp + 1.2;
          target.vibration = target.nominalVibration + 0.08;
          target.ewmaTemp = target.nominalTemp;
          target.ewmaVibration = target.nominalVibration;
          target.currentCapacity = target.processingCapacity;
          target.wearFactor = math.max(0.05, target.wearFactor * 0.35);
          target.riskScore = 12.5;
          target.healthScore = 93.0;
          target.anomalyReason = 'Recovered & verified via ${plan.planCode}';
          target.lastMaintenanceAt = now;
        } else if (plan.strategyType == 'reroute') {
          target.status = 'maintenance';
          target.currentCapacity = 0;
          target.anomalyReason = 'Jobs rerouted to ${plan.backupMachineCode}; awaiting maintenance';
        } else if (plan.strategyType == 'reschedule') {
          target.status = 'warning';
          target.currentCapacity = target.processingCapacity * 0.72;
          target.anomalyReason = 'Operating in derated safe mode pending repair';
        } else if (plan.strategyType == 'pause') {
          target.status = 'maintenance';
          target.currentCapacity = 0;
          target.anomalyReason = 'Safely paused by supervisor for emergency procurement';
        }
        target.updatedAt = now;
        await Machine.db.updateRow(session, target, transaction: tx);
      }

      // Reroute jobs to backup machine if specified.
      if (plan.backupMachineCode != null) {
        for (final op in ops) {
          if (op.assignedMachineCode == plan.targetMachineCode && op.status != 'completed') {
            op.assignedMachineCode = plan.backupMachineCode!;
            op.status = 'rerouted';
          }
        }
        await JobOperation.db.update(session, ops, transaction: tx);
      }

      // Update affected orders & quality batch release gates.
      for (final o in orders) {
        if (o.affectedByMachine == plan.targetMachineCode) {
          if (plan.strategyType == 'pause') {
            o.status = 'paused';
          } else {
            o.affectedByMachine = null;
            o.estimatedCompletionMinutes = math.max(
              factory.simMinutes + 20,
              o.deadlineMinutes - (plan.strategyType == 'combined' ? 18 : 6),
            );
            o.status = o.estimatedCompletionMinutes > o.deadlineMinutes ? 'delayed' : 'inProgress';
          }
          o.updatedAt = now;
        }
      }
      await ProductionOrder.db.update(session, orders, transaction: tx);

      for (final b in batches) {
        if (b.machineCode == plan.targetMachineCode && b.status == 'passed') {
          b.status = 'inspectionRequired';
          b.flaggedReason = 'Post-recovery inspection gate required (${plan.planCode})';
          b.updatedAt = now;
        }
      }
      await QualityBatch.db.update(session, batches, transaction: tx);

      // Create maintenance ticket for traceability.
      final mntCode = 'MNT-${300 + factory.stateVersion}';
      await MaintenanceTicket.db.insertRow(
        session,
        MaintenanceTicket(
          factoryId: factoryId,
          ticketCode: mntCode,
          machineCode: plan.targetMachineCode,
          incidentCode: incidentCode,
          issueSummary: plan.title,
          rootCause: incident.description,
          requiredPartSku: plan.requiredPartSku,
          requiredPartQty: plan.requiredPartQty,
          estimatedMinutes: plan.estimatedDowntimeMin,
          estimatedCost: plan.estimatedCost,
          status: (plan.strategyType == 'repair' || plan.strategyType == 'combined' || plan.strategyType == 'reallocate')
              ? 'completed'
              : 'open',
          createdAt: now,
          completedAt: (plan.strategyType == 'repair' || plan.strategyType == 'combined' || plan.strategyType == 'reallocate')
              ? now
              : null,
        ),
        transaction: tx,
      );

      // Verification check inside transaction.
      final verified = target != null &&
          (plan.strategyType == 'pause' ||
              plan.strategyType == 'reroute' ||
              plan.strategyType == 'reschedule' ||
              (target.healthScore >= 80 && target.riskScore <= 25));

      incident.status = verified ? 'resolved' : 'rePlanning';
      incident.resolvedAtSimMin = verified ? factory.simMinutes : null;
      incident.resolutionSummary = verified
          ? 'Verified recovery executed using ${plan.title}. Inventory accounted and quality gates enforced.'
          : 'Verification failed safety threshold; incident held for re-planning.';
      incident.updatedAt = now;
      await Incident.db.updateRow(session, incident, transaction: tx);

      factory.stateVersion += 1;
      factory.updatedAt = now;
      await Factory.db.updateRow(session, factory, transaction: tx);

      // Update or insert approval record with unique execution key.
      final existingPending = await Approval.db.findFirstRow(
        session,
        where: (t) =>
            t.factoryId.equals(factoryId) &
            t.incidentCode.equals(incidentCode) &
            t.decision.equals('pending'),
        transaction: tx,
      );
      if (existingPending != null) {
        existingPending.planCode = planCode;
        existingPending.executionKey = execKey;
        existingPending.decision = 'approved';
        existingPending.actorName = actorName;
        existingPending.actorRole = actorRole;
        existingPending.reason = reason.isEmpty ? 'Approved by supervisor' : reason;
        existingPending.isExecuted = true;
        existingPending.verificationPassed = verified;
        existingPending.verificationNote = incident.resolutionSummary;
        existingPending.decidedAt = now;
        existingPending.executedAt = now;
        await Approval.db.updateRow(session, existingPending, transaction: tx);
      } else {
        await Approval.db.insertRow(
          session,
          Approval(
            factoryId: factoryId,
            incidentCode: incidentCode,
            planCode: planCode,
            executionKey: execKey,
            decision: 'approved',
            actorName: actorName,
            actorRole: actorRole,
            reason: reason.isEmpty ? 'Approved by supervisor' : reason,
            stateVersionApproved: plan.stateVersionSnapshot,
            isExecuted: true,
            verificationPassed: verified,
            verificationNote: incident.resolutionSummary,
            decidedAt: now,
            executedAt: now,
            createdAt: now,
          ),
          transaction: tx,
        );
      }

      // Record executed simulation outcome.
      await SimulationRun.db.insertRow(
        session,
        SimulationRun(
          factoryId: factoryId,
          incidentCode: incidentCode,
          runCode: 'EXEC-${now.millisecondsSinceEpoch % 100000}',
          strategyLabel: 'Executed: ${plan.title}',
          planCode: planCode,
          seed: factory.seed,
          isBaseline: false,
          isCounterfactual: false,
          snapshotStateVersion: factory.stateVersion,
          downtimeMinutes: plan.estimatedDowntimeMin,
          recoveryCost: plan.estimatedCost,
          orderCompletionMinutes: orders.isEmpty
              ? 180
              : orders.map((o) => o.estimatedCompletionMinutes).reduce(math.max),
          throughputUnitsPerHr: 92.4,
          lateOrdersCount: orders.where((o) => o.status == 'delayed').length,
          qualityRiskScore: plan.estimatedQualityRisk,
          affectedOrdersCount: 1,
          batchesFlaggedPercent: 100.0,
          summary: incident.resolutionSummary ?? 'Executed',
          createdAt: now,
        ),
        transaction: tx,
      );

      await AuditEvent.db.insert(
        session,
        [
          AuditEvent(
            factoryId: factoryId,
            incidentCode: incidentCode,
            eventType: 'approval_granted',
            actor: actorName,
            title: 'Supervisor Approved $planCode',
            detail: 'Reason: ${reason.isEmpty ? "Approved for simulated execution" : reason}',
            evidenceJson: jsonEncode({'executionKey': execKey, 'stateVersion': plan.stateVersionSnapshot}),
            simMinutes: factory.simMinutes,
            createdAt: now,
          ),
          AuditEvent(
            factoryId: factoryId,
            incidentCode: incidentCode,
            eventType: verified ? 'recovery_verified' : 'verification_failed',
            actor: 'Quality & Verification Engine',
            title: verified ? 'Recovery Executed & Verified' : 'Verification Failed — Re-Plan Held',
            detail: incident.resolutionSummary ?? '',
            evidenceJson: jsonEncode({'planCode': planCode, 'partUsed': plan.requiredPartSku, 'verified': verified}),
            simMinutes: factory.simMinutes,
            createdAt: now,
          ),
        ],
        transaction: tx,
      );

      return (
        ok: true,
        code: verified ? 'EXECUTED_VERIFIED' : 'VERIFICATION_FAILED',
        message: incident.resolutionSummary ?? 'Recovery processed.',
      );
    });

    return ActionResultDto(
      ok: txOutcome.ok,
      code: txOutcome.code,
      message: txOutcome.message,
      stateVersion: factory.stateVersion,
      incidentCode: incidentCode,
      planCode: planCode,
    );
  }

  /// Updates scoring weights and re-ranks plans for the active incident.
  static Future<List<RecoveryPlan>> updateWeightsAndRerank(
    Session session, {
    required int factoryId,
    required ScoreWeightsDto weights,
    String? incidentCode,
  }) async {
    final factory = await Factory.db.findById(session, factoryId);
    if (factory == null) throw Exception('Factory not found.');

    factory.weightDowntime = weights.downtime.clamp(0.0, 1.0);
    factory.weightCost = weights.cost.clamp(0.0, 1.0);
    factory.weightDelay = weights.delay.clamp(0.0, 1.0);
    factory.weightThroughput = weights.throughput.clamp(0.0, 1.0);
    factory.weightQuality = weights.quality.clamp(0.0, 1.0);
    factory.updatedAt = DateTime.now().toUtc();
    await Factory.db.updateRow(session, factory);

    String? targetInc = incidentCode;
    if (targetInc == null) {
      final latest = await Incident.db.findFirstRow(
        session,
        where: (t) => t.factoryId.equals(factoryId),
        orderBy: (t) => t.id.desc(),
      );
      targetInc = latest?.incidentCode;
    }
    if (targetInc == null) return [];

    final plans = await RecoveryPlan.db.find(
      session,
      where: (t) => t.factoryId.equals(factoryId) & t.incidentCode.equals(targetInc!),
    );
    final ranked = RecoveryOptimizer.rankPlans(
      plans: plans,
      weights: weights,
    );
    await RecoveryPlan.db.update(session, ranked);
    return ranked;
  }

  /// Resets the isolated factory to a clean healthy seeded state (with optional seed).
  static Future<DashboardSnapshotDto> resetFactory(
    Session session, {
    required DemoSession demoSession,
    int? newSeed,
  }) async {
    final oldFid = demoSession.factoryId;
    final oldFactory = await Factory.db.findById(session, oldFid);
    final seed = newSeed ?? oldFactory?.seed ?? 20260401;
    final suffix = '${DateTime.now().millisecondsSinceEpoch % 1000000}';
    final newFactory = await SeedFactoryBuilder.seedNewFactory(
      session,
      code: 'FM-${demoSession.tokenHash.substring(0, 6).toUpperCase()}-$suffix',
      name: 'FactoryMind Line A (${demoSession.displayLabel})',
      seed: seed,
      llmEnabled: oldFactory?.llmEnabled ?? true,
    );

    demoSession.factoryId = newFactory.id!;
    demoSession.lastActiveAt = DateTime.now().toUtc();
    await DemoSession.db.updateRow(session, demoSession);

    return buildDashboard(session, newFactory.id!);
  }
}
