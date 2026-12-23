import 'dart:convert';
import 'package:factorymind_server/src/generated/protocol.dart';
import 'package:factorymind_server/src/optimization/recovery_optimizer.dart';
import 'package:factorymind_server/src/simulation/anomaly_detector.dart';
import 'package:factorymind_server/src/simulation/factory_simulator.dart';
import 'package:factorymind_server/src/simulation/impact_graph.dart';
import 'package:factorymind_server/src/simulation/seeded_rng.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 4, 1, 10, 0);

  Factory makeFactory({int seed = 20260401}) => Factory(
        id: 1,
        name: 'Test Line',
        code: 'FM-TEST',
        seed: seed,
        simTick: 20,
        simMinutes: 40,
        isRunning: true,
        speedMultiplier: 1.0,
        stateVersion: 1,
        weightDowntime: 0.30,
        weightCost: 0.20,
        weightDelay: 0.25,
        weightThroughput: 0.15,
        weightQuality: 0.10,
        llmEnabled: false,
        updatedAt: now,
      );

  List<Machine> makeMachines() => [
        Machine(id: 1, factoryId: 1, machineCode: 'CNC-01', name: 'CNC Primary', machineType: 'milling', zone: 'A', status: 'healthy', temperature: 54, nominalTemp: 54, maxTemp: 76, vibration: 1.6, nominalVibration: 1.6, maxVibration: 4.2, loadPercent: 72, energyKw: 18, healthScore: 93, riskScore: 11, processingCapacity: 110, currentCapacity: 110, queueLength: 1, downtimeMinutes: 0, posX: 0, posY: 0, ewmaTemp: 54, ewmaVibration: 1.6, wearFactor: 0.08, updatedAt: now),
        Machine(id: 2, factoryId: 1, machineCode: 'CNC-02', name: 'CNC Backup', machineType: 'milling_backup', zone: 'A', status: 'healthy', temperature: 45, nominalTemp: 46, maxTemp: 76, vibration: 1.2, nominalVibration: 1.2, maxVibration: 4.2, loadPercent: 26, energyKw: 9, healthScore: 96, riskScore: 6, processingCapacity: 92, currentCapacity: 92, queueLength: 0, downtimeMinutes: 0, backupForCode: 'CNC-01,DRL-01', posX: 0, posY: 1, ewmaTemp: 45, ewmaVibration: 1.2, wearFactor: 0.04, updatedAt: now),
        Machine(id: 3, factoryId: 1, machineCode: 'DRL-01', name: 'Drilling', machineType: 'drilling', zone: 'B', status: 'healthy', temperature: 52, nominalTemp: 52, maxTemp: 74, vibration: 1.7, nominalVibration: 1.7, maxVibration: 4.0, loadPercent: 78, energyKw: 15, healthScore: 90, riskScore: 15, processingCapacity: 98, currentCapacity: 98, queueLength: 2, downtimeMinutes: 0, posX: 1, posY: 0, ewmaTemp: 52, ewmaVibration: 1.7, wearFactor: 0.12, updatedAt: now),
        Machine(id: 4, factoryId: 1, machineCode: 'WLD-01', name: 'Welding', machineType: 'welding', zone: 'B', status: 'healthy', temperature: 71, nominalTemp: 71, maxTemp: 96, vibration: 1.9, nominalVibration: 1.9, maxVibration: 4.4, loadPercent: 70, energyKw: 22, healthScore: 91, riskScore: 13, processingCapacity: 96, currentCapacity: 96, queueLength: 1, downtimeMinutes: 0, posX: 2, posY: 0, ewmaTemp: 71, ewmaVibration: 1.9, wearFactor: 0.10, updatedAt: now),
        Machine(id: 5, factoryId: 1, machineCode: 'CNV-01', name: 'Conveyor', machineType: 'conveyor', zone: 'C', status: 'healthy', temperature: 39, nominalTemp: 39, maxTemp: 62, vibration: 1.4, nominalVibration: 1.4, maxVibration: 3.6, loadPercent: 68, energyKw: 8, healthScore: 94, riskScore: 9, processingCapacity: 130, currentCapacity: 130, queueLength: 1, downtimeMinutes: 0, posX: 3, posY: 0, ewmaTemp: 39, ewmaVibration: 1.4, wearFactor: 0.06, updatedAt: now),
      ];

  List<MachineDependency> makeDeps() => [
        MachineDependency(factoryId: 1, fromMachineCode: 'CNC-01', toMachineCode: 'DRL-01', dependencyType: 'primary', speedFactor: 1.0, isActive: true),
        MachineDependency(factoryId: 1, fromMachineCode: 'CNC-02', toMachineCode: 'DRL-01', dependencyType: 'backup', speedFactor: 0.85, isActive: true),
        MachineDependency(factoryId: 1, fromMachineCode: 'DRL-01', toMachineCode: 'WLD-01', dependencyType: 'primary', speedFactor: 1.0, isActive: true),
        MachineDependency(factoryId: 1, fromMachineCode: 'WLD-01', toMachineCode: 'CNV-01', dependencyType: 'conveyor', speedFactor: 1.0, isActive: true),
      ];

  List<ProductionOrder> makeOrders() => [
        ProductionOrder(id: 1, factoryId: 1, orderCode: 'ORD-1001', productType: 'Valve Housing', quantity: 1000, completedQty: 260, priority: 'urgent', deadlineMinutes: 195, estimatedCompletionMinutes: 172, currentStage: 'Drilling', status: 'inProgress', progressPercent: 26, isUrgentDemo: true, updatedAt: now),
      ];

  List<JobOperation> makeOps() => [
        JobOperation(id: 1, factoryId: 1, orderCode: 'ORD-1001', sequenceIndex: 1, operationName: 'Drilling', requiredType: 'drilling', assignedMachineCode: 'DRL-01', backupMachineCode: 'CNC-02', durationMinutes: 38, remainingMinutes: 28, status: 'running', batchCode: 'BCH-1001A'),
        JobOperation(id: 2, factoryId: 1, orderCode: 'ORD-1001', sequenceIndex: 2, operationName: 'Welding', requiredType: 'welding', assignedMachineCode: 'WLD-01', durationMinutes: 26, remainingMinutes: 26, status: 'queued', batchCode: 'BCH-1001A'),
      ];

  List<InventoryItem> makeInventory({int drlClgQty = 3, int drlAltQty = 2}) => [
        InventoryItem(id: 1, factoryId: 1, sku: 'SP-DRL-CLG', name: 'Coolant Pump', category: 'Thermal', compatibleMachines: 'DRL-01', availableQty: drlClgQty, reservedQty: 0, minThreshold: 2, unitCost: 620, leadTimeMinutes: 180, alternativeSku: 'SP-DRL-CLG-ALT', updatedAt: now),
        InventoryItem(id: 2, factoryId: 1, sku: 'SP-DRL-CLG-ALT', name: 'Coolant Alt', category: 'Thermal', compatibleMachines: 'DRL-01', availableQty: drlAltQty, reservedQty: 0, minThreshold: 1, unitCost: 780, leadTimeMinutes: 240, updatedAt: now),
      ];

  List<QualityBatch> makeBatches() => [
        QualityBatch(id: 1, factoryId: 1, batchCode: 'BCH-1001A', orderCode: 'ORD-1001', machineCode: 'DRL-01', unitCount: 500, riskScore: 14, status: 'passed', updatedAt: now),
      ];

  group('SeededRng', () {
    test('produces identical sequences for identical seeds', () {
      final a = SeededRng(20260401);
      final b = SeededRng(20260401);
      for (var i = 0; i < 10; i++) {
        expect(a.nextDouble(), equals(b.nextDouble()));
      }
    });
  });

  group('AnomalyDetector', () {
    test('classifies nominal telemetry as healthy', () {
      final eval = AnomalyDetector.evaluate(
        temperature: 52.4,
        nominalTemp: 52.0,
        maxTemp: 74.0,
        vibration: 1.72,
        nominalVibration: 1.70,
        maxVibration: 4.0,
        loadPercent: 72.0,
        prevEwmaTemp: 52.1,
        prevEwmaVibration: 1.69,
        wearFactor: 0.08,
        recentTemps: [51.8, 52.0, 52.2, 51.9, 52.1, 52.3],
        recentVibs: [1.68, 1.70, 1.71, 1.69, 1.70, 1.72],
      );
      expect(eval.severity, equals('healthy'));
      expect(eval.isAnomaly, isFalse);
      expect(eval.riskScore, lessThan(30));
    });

    test('flags overheating spike as critical with high Z-score', () {
      final eval = AnomalyDetector.evaluate(
        temperature: 89.0,
        nominalTemp: 52.0,
        maxTemp: 74.0,
        vibration: 3.9,
        nominalVibration: 1.7,
        maxVibration: 4.0,
        loadPercent: 95.0,
        prevEwmaTemp: 58.0,
        prevEwmaVibration: 2.0,
        wearFactor: 0.3,
        recentTemps: [51.5, 52.0, 52.4, 52.2, 53.0, 55.0],
        recentVibs: [1.65, 1.70, 1.72, 1.71, 1.75, 1.9],
      );
      expect(eval.isAnomaly, isTrue);
      expect(eval.severity, anyOf('critical', 'failed'));
      expect(eval.zScoreTemp, greaterThan(5.0));
      expect(eval.contributors, isNotEmpty);
    });
  });

  group('ImpactGraphEngine', () {
    test('identifies direct, indirect, upstream, exposed orders, and backup routes', () {
      final impact = ImpactGraphEngine.analyze(
        sourceMachineCode: 'DRL-01',
        machines: makeMachines(),
        dependencies: makeDeps(),
        operations: makeOps(),
        orders: makeOrders(),
        inventory: makeInventory(),
      );
      expect(impact.directlyAffected, contains('WLD-01'));
      expect(impact.indirectlyAffected, contains('CNV-01'));
      expect(impact.upstreamBlocked, contains('CNC-01'));
      expect(impact.affectedOrders, contains('ORD-1001'));
      expect(impact.alternativeRoutes.any((r) => r.contains('CNC-02')), isTrue);
    });
  });

  group('FactorySimulator', () {
    test('runs deterministically for identical seed', () {
      final f1 = makeFactory(seed: 42);
      final m1 = makeMachines();
      final o1 = makeOrders();
      final op1 = makeOps();
      final b1 = makeBatches();
      FactorySimulator.step(factory: f1, machines: m1, orders: o1, operations: op1, qualityBatches: b1, recentTempsByMachine: const {}, recentVibsByMachine: const {});

      final f2 = makeFactory(seed: 42);
      final m2 = makeMachines();
      final o2 = makeOrders();
      final op2 = makeOps();
      final b2 = makeBatches();
      FactorySimulator.step(factory: f2, machines: m2, orders: o2, operations: op2, qualityBatches: b2, recentTempsByMachine: const {}, recentVibsByMachine: const {});

      for (var i = 0; i < m1.length; i++) {
        expect(m1[i].temperature, equals(m2[i].temperature));
        expect(m1[i].vibration, equals(m2[i].vibration));
        expect(m1[i].riskScore, equals(m2[i].riskScore));
      }
    });

    test('fault injection degrades target capacity and flags quality batch', () {
      final f = makeFactory();
      final ms = makeMachines();
      final drl = ms.firstWhere((m) => m.machineCode == 'DRL-01');
      final batches = makeBatches();
      FactorySimulator.applyFault(drl, 'overheating');
      expect(drl.status, equals('critical'));
      expect(drl.currentCapacity, lessThan(drl.processingCapacity));

      FactorySimulator.step(
        factory: f,
        machines: ms,
        orders: makeOrders(),
        operations: makeOps(),
        qualityBatches: batches,
        recentTempsByMachine: const {},
        recentVibsByMachine: const {},
      );
      expect(batches.first.status, equals('inspectionRequired'));
    });
  });

  group('RecoveryOptimizer & Counterfactual Isolation', () {
    test('marks direct repair infeasible when primary spare stock is 0 and does not mutate live state', () {
      final f = makeFactory();
      final ms = makeMachines();
      final drl = ms.firstWhere((m) => m.machineCode == 'DRL-01');
      FactorySimulator.applyFault(drl, 'overheating');
      final inv = makeInventory(drlClgQty: 0, drlAltQty: 2);
      final origAvailable = inv.first.availableQty;
      final ops = makeOps();
      final origAssigned = ops.first.assignedMachineCode;
      final inc = Incident(
        factoryId: 1,
        incidentCode: 'INC-101',
        machineCode: 'DRL-01',
        faultType: 'overheating',
        severity: 'critical',
        title: 'DRL-01 Overheat',
        description: 'Test',
        status: 'planning',
        stateVersionAtCreate: 1,
        impactedMachinesJson: '["WLD-01"]',
        impactedOrdersJson: '["ORD-1001"]',
        impactedBatchesJson: '["BCH-1001A"]',
        aiModeUsed: 'deterministic-fallback',
        detectedAtSimMin: 40,
        createdAt: now,
        updatedAt: now,
      );
      final impact = ImpactGraphEngine.analyze(
        sourceMachineCode: 'DRL-01',
        machines: ms,
        dependencies: makeDeps(),
        operations: ops,
        orders: makeOrders(),
        inventory: inv,
      );
      final bundle = RecoveryOptimizer.generateAndEvaluate(
        factory: f,
        incident: inc,
        machines: ms,
        dependencies: makeDeps(),
        orders: makeOrders(),
        operations: ops,
        inventory: inv,
        qualityBatches: makeBatches(),
        impact: impact,
        runSuffix: 'T1',
      );

      final directRepair = bundle.plans.firstWhere((p) => p.strategyType == 'repair');
      expect(directRepair.isFeasible, isFalse);
      expect(directRepair.infeasibilityReasonsJson, contains('SP-DRL-CLG'));
      expect(bundle.recommendedPlan, isNotNull);
      expect(bundle.recommendedPlan!.isFeasible, isTrue);

      // Verify counterfactual simulation NEVER mutated live inventory or job assignment!
      expect(inv.first.availableQty, equals(origAvailable));
      expect(ops.first.assignedMachineCode, equals(origAssigned));
    });

    test('produces valid 3-strategy benchmark with CSV and JSON outputs', () {
      final report = RecoveryOptimizer.runBenchmark(
        factory: makeFactory(),
        machines: makeMachines(),
        dependencies: makeDeps(),
        orders: makeOrders(),
        operations: makeOps(),
        inventory: makeInventory(),
        qualityBatches: makeBatches(),
      );
      expect(report.runs.length, equals(3));
      expect(report.csvContent, contains('Reactive Manual'));
      expect(report.csvContent, contains('FactoryMind (Agentic)'));
      final parsed = jsonDecode(report.jsonContent) as Map<String, dynamic>;
      expect((parsed['results'] as List).length, equals(3));
    });
  });
}
