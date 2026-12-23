/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:factorymind_client/src/protocol/protocol.dart' as _ifr2x2ar;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'agent_result.dart' as _i9tastlf;
import 'agent_run.dart' as _iqmrjvou;
import 'ai_status_dto.dart' as _ig94ll83;
import 'approval.dart' as _i7scgk7k;
import 'audit_event.dart' as _irb38j2y;
import 'factory.dart' as _iiqzvifg;
import 'incident.dart' as _iy4wsyyx;
import 'inventory_item.dart' as _i7jvgrl0;
import 'job_operation.dart' as _itc7kajm;
import 'machine.dart' as _i0hti3f2;
import 'machine_dependency.dart' as _ik58zu3k;
import 'maintenance_ticket.dart' as _i9wyam9c;
import 'production_order.dart' as _imzhzx3p;
import 'quality_batch.dart' as _ir1x6pa8;
import 'recovery_plan.dart' as _icv5msh4;
import 'simulation_run.dart' as _isxawg7j;

abstract class DashboardSnapshotDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSnapshotDto._({
    required this.factoryState,
    required this.machines,
    required this.dependencies,
    required this.orders,
    required this.jobOperations,
    required this.inventoryItems,
    required this.maintenanceTickets,
    required this.incidents,
    this.latestAgentRun,
    required this.latestAgentResults,
    required this.recoveryPlans,
    required this.simulationRuns,
    required this.approvals,
    required this.qualityBatches,
    required this.recentAuditEvents,
    required this.aiStatus,
    required this.operationalCount,
    required this.atRiskCount,
    required this.activeIncidentCount,
    required this.pendingApprovalCount,
    required this.ordersAtRiskCount,
    required this.totalDowntimeMin,
    required this.factoryHealthAvg,
    required this.totalEnergyKw,
    required this.throughputUnitsPerHr,
  });

  factory DashboardSnapshotDto({
    required _iiqzvifg.Factory factoryState,
    required List<_i0hti3f2.Machine> machines,
    required List<_ik58zu3k.MachineDependency> dependencies,
    required List<_imzhzx3p.ProductionOrder> orders,
    required List<_itc7kajm.JobOperation> jobOperations,
    required List<_i7jvgrl0.InventoryItem> inventoryItems,
    required List<_i9wyam9c.MaintenanceTicket> maintenanceTickets,
    required List<_iy4wsyyx.Incident> incidents,
    _iqmrjvou.AgentRun? latestAgentRun,
    required List<_i9tastlf.AgentResult> latestAgentResults,
    required List<_icv5msh4.RecoveryPlan> recoveryPlans,
    required List<_isxawg7j.SimulationRun> simulationRuns,
    required List<_i7scgk7k.Approval> approvals,
    required List<_ir1x6pa8.QualityBatch> qualityBatches,
    required List<_irb38j2y.AuditEvent> recentAuditEvents,
    required _ig94ll83.AiStatusDto aiStatus,
    required int operationalCount,
    required int atRiskCount,
    required int activeIncidentCount,
    required int pendingApprovalCount,
    required int ordersAtRiskCount,
    required double totalDowntimeMin,
    required double factoryHealthAvg,
    required double totalEnergyKw,
    required double throughputUnitsPerHr,
  }) = _DashboardSnapshotDtoImpl;

  factory DashboardSnapshotDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DashboardSnapshotDto(
      factoryState: _ifr2x2ar.Protocol().deserialize<_iiqzvifg.Factory>(
        jsonSerialization['factoryState'],
      ),
      machines: _ifr2x2ar.Protocol().deserialize<List<_i0hti3f2.Machine>>(
        jsonSerialization['machines'],
      ),
      dependencies: _ifr2x2ar.Protocol()
          .deserialize<List<_ik58zu3k.MachineDependency>>(
            jsonSerialization['dependencies'],
          ),
      orders: _ifr2x2ar.Protocol().deserialize<List<_imzhzx3p.ProductionOrder>>(
        jsonSerialization['orders'],
      ),
      jobOperations: _ifr2x2ar.Protocol()
          .deserialize<List<_itc7kajm.JobOperation>>(
            jsonSerialization['jobOperations'],
          ),
      inventoryItems: _ifr2x2ar.Protocol()
          .deserialize<List<_i7jvgrl0.InventoryItem>>(
            jsonSerialization['inventoryItems'],
          ),
      maintenanceTickets: _ifr2x2ar.Protocol()
          .deserialize<List<_i9wyam9c.MaintenanceTicket>>(
            jsonSerialization['maintenanceTickets'],
          ),
      incidents: _ifr2x2ar.Protocol().deserialize<List<_iy4wsyyx.Incident>>(
        jsonSerialization['incidents'],
      ),
      latestAgentRun: jsonSerialization['latestAgentRun'] == null
          ? null
          : _ifr2x2ar.Protocol().deserialize<_iqmrjvou.AgentRun>(
              jsonSerialization['latestAgentRun'],
            ),
      latestAgentResults: _ifr2x2ar.Protocol()
          .deserialize<List<_i9tastlf.AgentResult>>(
            jsonSerialization['latestAgentResults'],
          ),
      recoveryPlans: _ifr2x2ar.Protocol()
          .deserialize<List<_icv5msh4.RecoveryPlan>>(
            jsonSerialization['recoveryPlans'],
          ),
      simulationRuns: _ifr2x2ar.Protocol()
          .deserialize<List<_isxawg7j.SimulationRun>>(
            jsonSerialization['simulationRuns'],
          ),
      approvals: _ifr2x2ar.Protocol().deserialize<List<_i7scgk7k.Approval>>(
        jsonSerialization['approvals'],
      ),
      qualityBatches: _ifr2x2ar.Protocol()
          .deserialize<List<_ir1x6pa8.QualityBatch>>(
            jsonSerialization['qualityBatches'],
          ),
      recentAuditEvents: _ifr2x2ar.Protocol()
          .deserialize<List<_irb38j2y.AuditEvent>>(
            jsonSerialization['recentAuditEvents'],
          ),
      aiStatus: _ifr2x2ar.Protocol().deserialize<_ig94ll83.AiStatusDto>(
        jsonSerialization['aiStatus'],
      ),
      operationalCount: jsonSerialization['operationalCount'] as int,
      atRiskCount: jsonSerialization['atRiskCount'] as int,
      activeIncidentCount: jsonSerialization['activeIncidentCount'] as int,
      pendingApprovalCount: jsonSerialization['pendingApprovalCount'] as int,
      ordersAtRiskCount: jsonSerialization['ordersAtRiskCount'] as int,
      totalDowntimeMin: (jsonSerialization['totalDowntimeMin'] as num)
          .toDouble(),
      factoryHealthAvg: (jsonSerialization['factoryHealthAvg'] as num)
          .toDouble(),
      totalEnergyKw: (jsonSerialization['totalEnergyKw'] as num).toDouble(),
      throughputUnitsPerHr: (jsonSerialization['throughputUnitsPerHr'] as num)
          .toDouble(),
    );
  }

  _iiqzvifg.Factory factoryState;

  List<_i0hti3f2.Machine> machines;

  List<_ik58zu3k.MachineDependency> dependencies;

  List<_imzhzx3p.ProductionOrder> orders;

  List<_itc7kajm.JobOperation> jobOperations;

  List<_i7jvgrl0.InventoryItem> inventoryItems;

  List<_i9wyam9c.MaintenanceTicket> maintenanceTickets;

  List<_iy4wsyyx.Incident> incidents;

  _iqmrjvou.AgentRun? latestAgentRun;

  List<_i9tastlf.AgentResult> latestAgentResults;

  List<_icv5msh4.RecoveryPlan> recoveryPlans;

  List<_isxawg7j.SimulationRun> simulationRuns;

  List<_i7scgk7k.Approval> approvals;

  List<_ir1x6pa8.QualityBatch> qualityBatches;

  List<_irb38j2y.AuditEvent> recentAuditEvents;

  _ig94ll83.AiStatusDto aiStatus;

  int operationalCount;

  int atRiskCount;

  int activeIncidentCount;

  int pendingApprovalCount;

  int ordersAtRiskCount;

  double totalDowntimeMin;

  double factoryHealthAvg;

  double totalEnergyKw;

  double throughputUnitsPerHr;

  /// Returns a shallow copy of this [DashboardSnapshotDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSnapshotDto copyWith({
    _iiqzvifg.Factory? factoryState,
    List<_i0hti3f2.Machine>? machines,
    List<_ik58zu3k.MachineDependency>? dependencies,
    List<_imzhzx3p.ProductionOrder>? orders,
    List<_itc7kajm.JobOperation>? jobOperations,
    List<_i7jvgrl0.InventoryItem>? inventoryItems,
    List<_i9wyam9c.MaintenanceTicket>? maintenanceTickets,
    List<_iy4wsyyx.Incident>? incidents,
    _iqmrjvou.AgentRun? latestAgentRun =
        const _UndefinedDashboardSnapshotDto$latestAgentRun(),
    List<_i9tastlf.AgentResult>? latestAgentResults,
    List<_icv5msh4.RecoveryPlan>? recoveryPlans,
    List<_isxawg7j.SimulationRun>? simulationRuns,
    List<_i7scgk7k.Approval>? approvals,
    List<_ir1x6pa8.QualityBatch>? qualityBatches,
    List<_irb38j2y.AuditEvent>? recentAuditEvents,
    _ig94ll83.AiStatusDto? aiStatus,
    int? operationalCount,
    int? atRiskCount,
    int? activeIncidentCount,
    int? pendingApprovalCount,
    int? ordersAtRiskCount,
    double? totalDowntimeMin,
    double? factoryHealthAvg,
    double? totalEnergyKw,
    double? throughputUnitsPerHr,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSnapshotDto',
      'factoryState': factoryState.toJson(),
      'machines': machines.toJson(valueToJson: (v) => v.toJson()),
      'dependencies': dependencies.toJson(valueToJson: (v) => v.toJson()),
      'orders': orders.toJson(valueToJson: (v) => v.toJson()),
      'jobOperations': jobOperations.toJson(valueToJson: (v) => v.toJson()),
      'inventoryItems': inventoryItems.toJson(valueToJson: (v) => v.toJson()),
      'maintenanceTickets': maintenanceTickets.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'incidents': incidents.toJson(valueToJson: (v) => v.toJson()),
      if (latestAgentRun != null) 'latestAgentRun': latestAgentRun?.toJson(),
      'latestAgentResults': latestAgentResults.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recoveryPlans': recoveryPlans.toJson(valueToJson: (v) => v.toJson()),
      'simulationRuns': simulationRuns.toJson(valueToJson: (v) => v.toJson()),
      'approvals': approvals.toJson(valueToJson: (v) => v.toJson()),
      'qualityBatches': qualityBatches.toJson(valueToJson: (v) => v.toJson()),
      'recentAuditEvents': recentAuditEvents.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'aiStatus': aiStatus.toJson(),
      'operationalCount': operationalCount,
      'atRiskCount': atRiskCount,
      'activeIncidentCount': activeIncidentCount,
      'pendingApprovalCount': pendingApprovalCount,
      'ordersAtRiskCount': ordersAtRiskCount,
      'totalDowntimeMin': totalDowntimeMin,
      'factoryHealthAvg': factoryHealthAvg,
      'totalEnergyKw': totalEnergyKw,
      'throughputUnitsPerHr': throughputUnitsPerHr,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSnapshotDto',
      'factoryState': factoryState.toJsonForProtocol(),
      'machines': machines.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'dependencies': dependencies.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'orders': orders.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'jobOperations': jobOperations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'inventoryItems': inventoryItems.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'maintenanceTickets': maintenanceTickets.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'incidents': incidents.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (latestAgentRun != null)
        'latestAgentRun': latestAgentRun?.toJsonForProtocol(),
      'latestAgentResults': latestAgentResults.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recoveryPlans': recoveryPlans.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'simulationRuns': simulationRuns.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'approvals': approvals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'qualityBatches': qualityBatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentAuditEvents': recentAuditEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'aiStatus': aiStatus.toJsonForProtocol(),
      'operationalCount': operationalCount,
      'atRiskCount': atRiskCount,
      'activeIncidentCount': activeIncidentCount,
      'pendingApprovalCount': pendingApprovalCount,
      'ordersAtRiskCount': ordersAtRiskCount,
      'totalDowntimeMin': totalDowntimeMin,
      'factoryHealthAvg': factoryHealthAvg,
      'totalEnergyKw': totalEnergyKw,
      'throughputUnitsPerHr': throughputUnitsPerHr,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardSnapshotDto$latestAgentRun
    extends _isc.UndefinedSentinel
    implements _iqmrjvou.AgentRun {
  const _UndefinedDashboardSnapshotDto$latestAgentRun();
}

class _DashboardSnapshotDtoImpl extends DashboardSnapshotDto {
  _DashboardSnapshotDtoImpl({
    required _iiqzvifg.Factory factoryState,
    required List<_i0hti3f2.Machine> machines,
    required List<_ik58zu3k.MachineDependency> dependencies,
    required List<_imzhzx3p.ProductionOrder> orders,
    required List<_itc7kajm.JobOperation> jobOperations,
    required List<_i7jvgrl0.InventoryItem> inventoryItems,
    required List<_i9wyam9c.MaintenanceTicket> maintenanceTickets,
    required List<_iy4wsyyx.Incident> incidents,
    _iqmrjvou.AgentRun? latestAgentRun,
    required List<_i9tastlf.AgentResult> latestAgentResults,
    required List<_icv5msh4.RecoveryPlan> recoveryPlans,
    required List<_isxawg7j.SimulationRun> simulationRuns,
    required List<_i7scgk7k.Approval> approvals,
    required List<_ir1x6pa8.QualityBatch> qualityBatches,
    required List<_irb38j2y.AuditEvent> recentAuditEvents,
    required _ig94ll83.AiStatusDto aiStatus,
    required int operationalCount,
    required int atRiskCount,
    required int activeIncidentCount,
    required int pendingApprovalCount,
    required int ordersAtRiskCount,
    required double totalDowntimeMin,
    required double factoryHealthAvg,
    required double totalEnergyKw,
    required double throughputUnitsPerHr,
  }) : super._(
         factoryState: factoryState,
         machines: machines,
         dependencies: dependencies,
         orders: orders,
         jobOperations: jobOperations,
         inventoryItems: inventoryItems,
         maintenanceTickets: maintenanceTickets,
         incidents: incidents,
         latestAgentRun: latestAgentRun,
         latestAgentResults: latestAgentResults,
         recoveryPlans: recoveryPlans,
         simulationRuns: simulationRuns,
         approvals: approvals,
         qualityBatches: qualityBatches,
         recentAuditEvents: recentAuditEvents,
         aiStatus: aiStatus,
         operationalCount: operationalCount,
         atRiskCount: atRiskCount,
         activeIncidentCount: activeIncidentCount,
         pendingApprovalCount: pendingApprovalCount,
         ordersAtRiskCount: ordersAtRiskCount,
         totalDowntimeMin: totalDowntimeMin,
         factoryHealthAvg: factoryHealthAvg,
         totalEnergyKw: totalEnergyKw,
         throughputUnitsPerHr: throughputUnitsPerHr,
       );

  /// Returns a shallow copy of this [DashboardSnapshotDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSnapshotDto copyWith({
    _iiqzvifg.Factory? factoryState,
    List<_i0hti3f2.Machine>? machines,
    List<_ik58zu3k.MachineDependency>? dependencies,
    List<_imzhzx3p.ProductionOrder>? orders,
    List<_itc7kajm.JobOperation>? jobOperations,
    List<_i7jvgrl0.InventoryItem>? inventoryItems,
    List<_i9wyam9c.MaintenanceTicket>? maintenanceTickets,
    List<_iy4wsyyx.Incident>? incidents,
    _iqmrjvou.AgentRun? latestAgentRun =
        const _UndefinedDashboardSnapshotDto$latestAgentRun(),
    List<_i9tastlf.AgentResult>? latestAgentResults,
    List<_icv5msh4.RecoveryPlan>? recoveryPlans,
    List<_isxawg7j.SimulationRun>? simulationRuns,
    List<_i7scgk7k.Approval>? approvals,
    List<_ir1x6pa8.QualityBatch>? qualityBatches,
    List<_irb38j2y.AuditEvent>? recentAuditEvents,
    _ig94ll83.AiStatusDto? aiStatus,
    int? operationalCount,
    int? atRiskCount,
    int? activeIncidentCount,
    int? pendingApprovalCount,
    int? ordersAtRiskCount,
    double? totalDowntimeMin,
    double? factoryHealthAvg,
    double? totalEnergyKw,
    double? throughputUnitsPerHr,
  }) {
    return DashboardSnapshotDto(
      factoryState: factoryState ?? this.factoryState.copyWith(),
      machines: machines ?? this.machines.map((e0) => e0.copyWith()).toList(),
      dependencies:
          dependencies ?? this.dependencies.map((e0) => e0.copyWith()).toList(),
      orders: orders ?? this.orders.map((e0) => e0.copyWith()).toList(),
      jobOperations:
          jobOperations ??
          this.jobOperations.map((e0) => e0.copyWith()).toList(),
      inventoryItems:
          inventoryItems ??
          this.inventoryItems.map((e0) => e0.copyWith()).toList(),
      maintenanceTickets:
          maintenanceTickets ??
          this.maintenanceTickets.map((e0) => e0.copyWith()).toList(),
      incidents:
          incidents ?? this.incidents.map((e0) => e0.copyWith()).toList(),
      latestAgentRun: latestAgentRun is _isc.UndefinedSentinel
          ? this.latestAgentRun?.copyWith()
          : latestAgentRun,
      latestAgentResults:
          latestAgentResults ??
          this.latestAgentResults.map((e0) => e0.copyWith()).toList(),
      recoveryPlans:
          recoveryPlans ??
          this.recoveryPlans.map((e0) => e0.copyWith()).toList(),
      simulationRuns:
          simulationRuns ??
          this.simulationRuns.map((e0) => e0.copyWith()).toList(),
      approvals:
          approvals ?? this.approvals.map((e0) => e0.copyWith()).toList(),
      qualityBatches:
          qualityBatches ??
          this.qualityBatches.map((e0) => e0.copyWith()).toList(),
      recentAuditEvents:
          recentAuditEvents ??
          this.recentAuditEvents.map((e0) => e0.copyWith()).toList(),
      aiStatus: aiStatus ?? this.aiStatus.copyWith(),
      operationalCount: operationalCount ?? this.operationalCount,
      atRiskCount: atRiskCount ?? this.atRiskCount,
      activeIncidentCount: activeIncidentCount ?? this.activeIncidentCount,
      pendingApprovalCount: pendingApprovalCount ?? this.pendingApprovalCount,
      ordersAtRiskCount: ordersAtRiskCount ?? this.ordersAtRiskCount,
      totalDowntimeMin: totalDowntimeMin ?? this.totalDowntimeMin,
      factoryHealthAvg: factoryHealthAvg ?? this.factoryHealthAvg,
      totalEnergyKw: totalEnergyKw ?? this.totalEnergyKw,
      throughputUnitsPerHr: throughputUnitsPerHr ?? this.throughputUnitsPerHr,
    );
  }
}
