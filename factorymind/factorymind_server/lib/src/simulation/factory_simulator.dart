import 'dart:math' as math;
import '../generated/protocol.dart';
import 'anomaly_detector.dart';
import 'seeded_rng.dart';

/// Fault definitions mapping fault types to telemetry physics, severity, and spare part needs.
class FaultSpec {
  final String faultType;
  final String label;
  final String defaultSku;
  final double baseRepairMin;
  final double baseRepairCost;
  final double capacityFactor;
  final double tempBias;
  final double vibBias;
  final double qualityRiskBoost;

  const FaultSpec({
    required this.faultType,
    required this.label,
    required this.defaultSku,
    required this.baseRepairMin,
    required this.baseRepairCost,
    required this.capacityFactor,
    required this.tempBias,
    required this.vibBias,
    required this.qualityRiskBoost,
  });
}

const Map<String, FaultSpec> kFaultSpecs = {
  'overheating': FaultSpec(
    faultType: 'overheating',
    label: 'Machine Overheating',
    defaultSku: 'SP-DRL-CLG',
    baseRepairMin: 42,
    baseRepairCost: 1450,
    capacityFactor: 0.35,
    tempBias: 36.0,
    vibBias: 2.1,
    qualityRiskBoost: 24.0,
  ),
  'vibration': FaultSpec(
    faultType: 'vibration',
    label: 'Excessive Vibration',
    defaultSku: 'SP-DRL-BRG',
    baseRepairMin: 55,
    baseRepairCost: 1850,
    capacityFactor: 0.48,
    tempBias: 11.0,
    vibBias: 4.8,
    qualityRiskBoost: 28.0,
  ),
  'breakdown': FaultSpec(
    faultType: 'breakdown',
    label: 'Sudden Machine Breakdown',
    defaultSku: 'SP-CNC-SPD',
    baseRepairMin: 95,
    baseRepairCost: 3900,
    capacityFactor: 0.0,
    tempBias: -6.0,
    vibBias: 5.5,
    qualityRiskBoost: 30.0,
  ),
  'spare_shortage': FaultSpec(
    faultType: 'spare_shortage',
    label: 'Spare-Part Shortage',
    defaultSku: 'SP-DRL-BRG',
    baseRepairMin: 120,
    baseRepairCost: 2950,
    capacityFactor: 0.55,
    tempBias: 9.0,
    vibBias: 3.1,
    qualityRiskBoost: 14.0,
  ),
  'conveyor_blockage': FaultSpec(
    faultType: 'conveyor_blockage',
    label: 'Conveyor Blockage',
    defaultSku: 'SP-CNV-BLT',
    baseRepairMin: 38,
    baseRepairCost: 1100,
    capacityFactor: 0.05,
    tempBias: 14.0,
    vibBias: 3.4,
    qualityRiskBoost: 12.0,
  ),
  'bottleneck': FaultSpec(
    faultType: 'bottleneck',
    label: 'Production Bottleneck',
    defaultSku: 'SP-ASM-SRV',
    baseRepairMin: 32,
    baseRepairCost: 920,
    capacityFactor: 0.42,
    tempBias: 12.0,
    vibBias: 1.6,
    qualityRiskBoost: 10.0,
  ),
  'quality_failure': FaultSpec(
    faultType: 'quality_failure',
    label: 'Quality Failure',
    defaultSku: 'SP-QLT-SEN',
    baseRepairMin: 44,
    baseRepairCost: 1320,
    capacityFactor: 0.50,
    tempBias: 6.0,
    vibBias: 2.3,
    qualityRiskBoost: 58.0,
  ),
  'backup_failure': FaultSpec(
    faultType: 'backup_failure',
    label: 'Backup Machine Failure',
    defaultSku: 'SP-CNC-SPD',
    baseRepairMin: 88,
    baseRepairCost: 3400,
    capacityFactor: 0.0,
    tempBias: 26.0,
    vibBias: 4.9,
    qualityRiskBoost: 22.0,
  ),
};

String defaultPartSkuForMachine(String machineCode, String faultType) {
  if (faultType == 'overheating') {
    if (machineCode.startsWith('DRL')) return 'SP-DRL-CLG';
    if (machineCode.startsWith('CNC')) return 'SP-CNC-SPD';
    if (machineCode.startsWith('WLD')) return 'SP-WLD-TOR';
    if (machineCode.startsWith('CNV')) return 'SP-CNV-BLT';
  }
  if (faultType == 'vibration' || faultType == 'spare_shortage') {
    if (machineCode.startsWith('DRL')) return 'SP-DRL-BRG';
    if (machineCode.startsWith('PCK')) return 'SP-PCK-ACT';
    if (machineCode.startsWith('CNC')) return 'SP-CNC-SPD';
  }
  if (machineCode.startsWith('WLD')) return 'SP-WLD-TOR';
  if (machineCode.startsWith('CNV')) return 'SP-CNV-BLT';
  if (machineCode.startsWith('QLT')) return 'SP-QLT-SEN';
  if (machineCode.startsWith('PCK')) return 'SP-PCK-ACT';
  if (machineCode.startsWith('ASM')) return 'SP-ASM-SRV';
  if (machineCode.startsWith('CNC')) return 'SP-CNC-SPD';
  return 'SP-DRL-CLG';
}

/// Pure, isolated snapshot of factory state used for counterfactual simulation
/// and deterministic evaluation without mutating active database rows.
class FactorySnapshot {
  int simTick;
  double simMinutes;
  final int seed;
  final List<Machine> machines;
  final List<MachineDependency> dependencies;
  final List<ProductionOrder> orders;
  final List<JobOperation> operations;
  final List<InventoryItem> inventory;
  final List<QualityBatch> qualityBatches;

  FactorySnapshot({
    required this.simTick,
    required this.simMinutes,
    required this.seed,
    required this.machines,
    required this.dependencies,
    required this.orders,
    required this.operations,
    required this.inventory,
    required this.qualityBatches,
  });

  factory FactorySnapshot.cloneFrom({
    required Factory factory,
    required List<Machine> machines,
    required List<MachineDependency> dependencies,
    required List<ProductionOrder> orders,
    required List<JobOperation> operations,
    required List<InventoryItem> inventory,
    required List<QualityBatch> qualityBatches,
  }) {
    return FactorySnapshot(
      simTick: factory.simTick,
      simMinutes: factory.simMinutes,
      seed: factory.seed,
      machines: machines.map((m) => m.copyWith()).toList(),
      dependencies: dependencies.map((d) => d.copyWith()).toList(),
      orders: orders.map((o) => o.copyWith()).toList(),
      operations: operations.map((op) => op.copyWith()).toList(),
      inventory: inventory.map((i) => i.copyWith()).toList(),
      qualityBatches: qualityBatches.map((q) => q.copyWith()).toList(),
    );
  }
}

/// Result of advancing a single simulation tick.
class SimTickResult {
  final List<TelemetryReading> newReadings;
  final List<String> newlyAnomalousMachines;
  final List<String> newlyFlaggedBatches;

  const SimTickResult({
    required this.newReadings,
    required this.newlyAnomalousMachines,
    required this.newlyFlaggedBatches,
  });
}

/// Physics-coupled discrete-event simulation engine.
/// Telemetry evolves smoothly with load, wear, ambient drift, and active faults.
class FactorySimulator {
  static const double minutesPerTick = 2.0;

  /// Advances a live or cloned factory state by one deterministic tick.
  static SimTickResult step({
    required Factory factory,
    required List<Machine> machines,
    required List<ProductionOrder> orders,
    required List<JobOperation> operations,
    required List<QualityBatch> qualityBatches,
    required Map<String, List<double>> recentTempsByMachine,
    required Map<String, List<double>> recentVibsByMachine,
    bool recordTelemetry = true,
  }) {
    final now = DateTime.now().toUtc();
    factory.simTick += 1;
    factory.simMinutes += minutesPerTick;
    factory.updatedAt = now;

    final rng = SeededRng(factory.seed ^ (factory.simTick * 7919));
    final readings = <TelemetryReading>[];
    final anomalous = <String>[];
    final flaggedBatches = <String>[];

    // Map active queued/running ops per machine
    final opsByMachine = <String, List<JobOperation>>{};
    for (final op in operations) {
      if (op.status != 'completed') {
        opsByMachine.putIfAbsent(op.assignedMachineCode, () => []).add(op);
      }
    }

    for (final m in machines) {
      final assignedOps = opsByMachine[m.machineCode] ?? const <JobOperation>[];
      m.queueLength = assignedOps.length;
      m.currentJobId = assignedOps.isNotEmpty
          ? '${assignedOps.first.orderCode}:${assignedOps.first.operationName}'
          : null;

      final faultSpec = m.activeFaultType != null ? kFaultSpecs[m.activeFaultType!] : null;

      // Determine target load based on active jobs & backup role.
      double targetLoad;
      if (m.status == 'maintenance') {
        targetLoad = 8.0;
      } else if (m.activeFaultType == 'breakdown' || m.activeFaultType == 'backup_failure') {
        targetLoad = 0.0;
      } else if (assignedOps.isNotEmpty) {
        targetLoad = (68.0 + assignedOps.length * 8.5 + rng.nextGaussian() * 1.8)
            .clamp(38.0, 99.0);
      } else {
        targetLoad = (22.0 + rng.nextGaussian() * 1.6).clamp(14.0, 42.0);
      }

      // Smoothly move load toward target (realistic inertia).
      m.loadPercent = _round1(m.loadPercent + (targetLoad - m.loadPercent) * 0.35);

      // Update wear drift gently under load.
      if (m.status != 'maintenance' && m.loadPercent > 15) {
        final faultWear = faultSpec != null ? 0.018 : 0.0012;
        m.wearFactor = (m.wearFactor + faultWear).clamp(0.0, 1.0);
      }

      // Effective capacity responds to fault & temperature derating.
      final capFactor = m.status == 'maintenance'
          ? 0.0
          : (faultSpec?.capacityFactor ?? 1.0);
      m.currentCapacity = _round1(m.processingCapacity * capFactor);

      // Load-coupled thermal physics (AR(1) toward equilibrium).
      final loadThermalDelta = (m.loadPercent - 50.0) * 0.14;
      final faultTempBias = m.status == 'maintenance' ? -6.0 : (faultSpec?.tempBias ?? 0.0);
      final targetTemp = m.nominalTemp +
          loadThermalDelta +
          m.wearFactor * 9.0 +
          faultTempBias +
          rng.nextGaussian() * 0.7;
      final tempRate = faultSpec != null ? 0.42 : 0.25;
      m.temperature = _round1(m.temperature + (targetTemp - m.temperature) * tempRate);

      // Vibration physics coupled to load, wear, and fault.
      final loadVibDelta = (m.loadPercent - 50.0) * 0.012;
      final faultVibBias = m.status == 'maintenance' ? -0.8 : (faultSpec?.vibBias ?? 0.0);
      final targetVib = m.nominalVibration +
          loadVibDelta +
          m.wearFactor * 1.2 +
          faultVibBias +
          rng.nextGaussian() * 0.09;
      final vibRate = faultSpec != null ? 0.45 : 0.28;
      m.vibration = _round2(math.max(0.2, m.vibration + (targetVib - m.vibration) * vibRate));

      // Energy consumption coupled to machine load & thermal inefficiency.
      final baseKw = m.processingCapacity * 0.22;
      final inefficiency = 1.0 + math.max(0.0, (m.temperature - m.nominalTemp) * 0.008);
      m.energyKw = _round1(
        m.status == 'maintenance' || (faultSpec != null && faultSpec.capacityFactor == 0.0)
            ? baseKw * 0.18
            : math.max(2.0, baseKw * (0.35 + 0.65 * (m.loadPercent / 100.0)) * inefficiency),
      );

      // Run deterministic anomaly detection against rolling telemetry history.
      final prevTemps = recentTempsByMachine[m.machineCode] ?? const <double>[];
      final prevVibs = recentVibsByMachine[m.machineCode] ?? const <double>[];
      final prevStatus = m.status;
      final eval = AnomalyDetector.evaluate(
        temperature: m.temperature,
        nominalTemp: m.nominalTemp,
        maxTemp: m.maxTemp,
        vibration: m.vibration,
        nominalVibration: m.nominalVibration,
        maxVibration: m.maxVibration,
        loadPercent: m.loadPercent,
        prevEwmaTemp: m.ewmaTemp,
        prevEwmaVibration: m.ewmaVibration,
        wearFactor: m.wearFactor,
        recentTemps: prevTemps,
        recentVibs: prevVibs,
        activeFaultType: m.activeFaultType,
        currentStatus: m.status,
      );

      m.ewmaTemp = eval.ewmaTemp;
      m.ewmaVibration = eval.ewmaVibration;
      m.riskScore = eval.riskScore;
      m.healthScore = eval.healthScore;
      m.anomalyReason = eval.reasonSummary;
      if (m.status != 'maintenance') {
        m.status = eval.severity;
      }
      m.updatedAt = now;

      if (m.status == 'failed' || m.status == 'critical' || m.status == 'maintenance') {
        m.downtimeMinutes = _round1(m.downtimeMinutes + minutesPerTick);
      }

      if (eval.isAnomaly && prevStatus == 'healthy' && m.status != 'healthy') {
        anomalous.add(m.machineCode);
      }

      // Flag associated quality batch whenever a machine is critical, failed, or drifting.
      if (assignedOps.isNotEmpty &&
          (m.status == 'critical' || m.status == 'failed' || m.activeFaultType == 'quality_failure')) {
        final activeBatchCodes = assignedOps.map((o) => o.batchCode).toSet();
        for (final b in qualityBatches) {
          if (activeBatchCodes.contains(b.batchCode) && b.status == 'passed') {
            b.riskScore = _round1(math.max(b.riskScore, eval.riskScore * 0.92));
            b.status = 'inspectionRequired';
            b.flaggedReason = 'Machine ${m.machineCode} anomaly (${m.activeFaultType ?? m.status}) during processing';
            b.updatedAt = now;
            flaggedBatches.add(b.batchCode);
          }
        }
      }

      // Advance active job operation on this machine proportionally to currentCapacity.
      if (assignedOps.isNotEmpty && m.currentCapacity > 0 && m.status != 'failed') {
        final op = assignedOps.first;
        final ratio = (m.currentCapacity / math.max(1.0, m.processingCapacity)).clamp(0.0, 1.2);
        final progressMin = minutesPerTick * ratio;
        op.remainingMinutes = _round1(math.max(0.0, op.remainingMinutes - progressMin));
        if (op.remainingMinutes <= 0) {
          op.status = 'completed';
        } else if (m.status == 'critical' || ratio < 0.3) {
          op.status = 'blocked';
        } else if (op.status != 'rerouted') {
          op.status = 'running';
        }
      }

      if (recordTelemetry) {
        readings.add(
          TelemetryReading(
            factoryId: factory.id ?? 0,
            machineCode: m.machineCode,
            simTick: factory.simTick,
            simMinutes: factory.simMinutes,
            temperature: m.temperature,
            vibration: m.vibration,
            loadPercent: m.loadPercent,
            energyKw: m.energyKw,
            healthScore: m.healthScore,
            riskScore: m.riskScore,
            zScoreTemp: eval.zScoreTemp,
            zScoreVibration: eval.zScoreVibration,
            isAnomaly: eval.isAnomaly,
            recordedAt: now,
          ),
        );
      }
    }

    // Recompute production order progress & ETA from remaining job operations.
    final opsByOrder = <String, List<JobOperation>>{};
    for (final op in operations) {
      opsByOrder.putIfAbsent(op.orderCode, () => []).add(op);
    }
    final machineByCode = {for (final m in machines) m.machineCode: m};

    for (final o in orders) {
      final orderOps = opsByOrder[o.orderCode] ?? const <JobOperation>[];
      if (orderOps.isEmpty) continue;
      orderOps.sort((a, b) => a.sequenceIndex.compareTo(b.sequenceIndex));

      var totalDur = 0.0;
      var remDur = 0.0;
      var estExtraDelay = 0.0;
      String? stage;
      String? affected;

      for (final op in orderOps) {
        totalDur += op.durationMinutes;
        remDur += op.remainingMinutes;
        if (op.status != 'completed' && stage == null) {
          stage = '${op.operationName} (${op.assignedMachineCode})';
        }
        final m = machineByCode[op.assignedMachineCode];
        if (op.status != 'completed' && m != null) {
          if (m.status == 'failed' || m.status == 'critical' || m.status == 'maintenance') {
            affected = m.machineCode;
            final slowFactor = m.currentCapacity <= 0
                ? 2.2
                : (m.processingCapacity / m.currentCapacity).clamp(1.0, 2.5);
            estExtraDelay += op.remainingMinutes * (slowFactor - 1.0);
          }
        }
      }

      final progress = totalDur <= 0 ? 100.0 : (((totalDur - remDur) / totalDur) * 100.0).clamp(0.0, 100.0);
      o.progressPercent = _round1(progress);
      o.completedQty = (o.quantity * (progress / 100.0)).round().clamp(0, o.quantity);
      o.currentStage = stage ?? 'Completed';
      o.estimatedCompletionMinutes = _round1(factory.simMinutes + remDur + estExtraDelay);
      o.affectedByMachine = affected;

      if (progress >= 99.9) {
        o.status = 'completed';
      } else if (o.status == 'paused') {
        // Keep paused until supervisor resumes.
      } else if (o.estimatedCompletionMinutes > o.deadlineMinutes + 15) {
        o.status = 'delayed';
      } else if (affected != null || o.estimatedCompletionMinutes > o.deadlineMinutes - 10) {
        o.status = 'atRisk';
      } else {
        o.status = 'inProgress';
      }
      o.updatedAt = now;
    }

    return SimTickResult(
      newReadings: readings,
      newlyAnomalousMachines: anomalous,
      newlyFlaggedBatches: flaggedBatches,
    );
  }

  /// Applies a fault injection directly to a machine in memory.
  static void applyFault(
    Machine machine,
    String faultType, {
    double severityBoost = 1.0,
  }) {
    final spec = kFaultSpecs[faultType] ?? kFaultSpecs['overheating']!;
    machine.activeFaultType = faultType;
    machine.temperature = _round1(machine.nominalTemp + spec.tempBias * severityBoost);
    machine.vibration = _round2(math.max(0.4, machine.nominalVibration + spec.vibBias * severityBoost));
    machine.wearFactor = (machine.wearFactor + 0.24 * severityBoost).clamp(0.0, 1.0);
    machine.currentCapacity = _round1(machine.processingCapacity * spec.capacityFactor);
    if (faultType == 'breakdown' || faultType == 'backup_failure') {
      machine.status = 'failed';
      machine.riskScore = 96.0;
      machine.healthScore = 14.0;
      machine.loadPercent = 0.0;
    } else if (faultType == 'overheating' || faultType == 'vibration' || faultType == 'conveyor_blockage') {
      machine.status = 'critical';
      machine.riskScore = _round1((78.0 * severityBoost).clamp(66.0, 94.0));
      machine.healthScore = _round1((100.0 - machine.riskScore * 0.85).clamp(12.0, 42.0));
    } else {
      machine.status = 'warning';
      machine.riskScore = _round1((58.0 * severityBoost).clamp(44.0, 76.0));
      machine.healthScore = _round1((100.0 - machine.riskScore * 0.78).clamp(30.0, 62.0));
    }
    machine.anomalyReason = '${spec.label} injected (synthetic scenario)';
    machine.updatedAt = DateTime.now().toUtc();
  }

  static double _round1(double v) => (v * 10).roundToDouble() / 10.0;
  static double _round2(double v) => (v * 100).roundToDouble() / 100.0;
}
