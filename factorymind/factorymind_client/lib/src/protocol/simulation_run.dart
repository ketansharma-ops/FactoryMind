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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class SimulationRun
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SimulationRun._({
    this.id,
    required this.factoryId,
    this.incidentCode,
    required this.runCode,
    required this.strategyLabel,
    this.planCode,
    required this.seed,
    required this.isBaseline,
    required this.isCounterfactual,
    required this.snapshotStateVersion,
    required this.downtimeMinutes,
    required this.recoveryCost,
    required this.orderCompletionMinutes,
    required this.throughputUnitsPerHr,
    required this.lateOrdersCount,
    required this.qualityRiskScore,
    required this.affectedOrdersCount,
    required this.batchesFlaggedPercent,
    required this.summary,
    required this.createdAt,
  });

  factory SimulationRun({
    int? id,
    required int factoryId,
    String? incidentCode,
    required String runCode,
    required String strategyLabel,
    String? planCode,
    required int seed,
    required bool isBaseline,
    required bool isCounterfactual,
    required int snapshotStateVersion,
    required double downtimeMinutes,
    required double recoveryCost,
    required double orderCompletionMinutes,
    required double throughputUnitsPerHr,
    required int lateOrdersCount,
    required double qualityRiskScore,
    required int affectedOrdersCount,
    required double batchesFlaggedPercent,
    required String summary,
    required DateTime createdAt,
  }) = _SimulationRunImpl;

  factory SimulationRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimulationRun(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String?,
      runCode: jsonSerialization['runCode'] as String,
      strategyLabel: jsonSerialization['strategyLabel'] as String,
      planCode: jsonSerialization['planCode'] as String?,
      seed: jsonSerialization['seed'] as int,
      isBaseline: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isBaseline'],
      ),
      isCounterfactual: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCounterfactual'],
      ),
      snapshotStateVersion: jsonSerialization['snapshotStateVersion'] as int,
      downtimeMinutes: (jsonSerialization['downtimeMinutes'] as num).toDouble(),
      recoveryCost: (jsonSerialization['recoveryCost'] as num).toDouble(),
      orderCompletionMinutes:
          (jsonSerialization['orderCompletionMinutes'] as num).toDouble(),
      throughputUnitsPerHr: (jsonSerialization['throughputUnitsPerHr'] as num)
          .toDouble(),
      lateOrdersCount: jsonSerialization['lateOrdersCount'] as int,
      qualityRiskScore: (jsonSerialization['qualityRiskScore'] as num)
          .toDouble(),
      affectedOrdersCount: jsonSerialization['affectedOrdersCount'] as int,
      batchesFlaggedPercent: (jsonSerialization['batchesFlaggedPercent'] as num)
          .toDouble(),
      summary: jsonSerialization['summary'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String? incidentCode;

  String runCode;

  String strategyLabel;

  String? planCode;

  int seed;

  bool isBaseline;

  bool isCounterfactual;

  int snapshotStateVersion;

  double downtimeMinutes;

  double recoveryCost;

  double orderCompletionMinutes;

  double throughputUnitsPerHr;

  int lateOrdersCount;

  double qualityRiskScore;

  int affectedOrdersCount;

  double batchesFlaggedPercent;

  String summary;

  DateTime createdAt;

  /// Returns a shallow copy of this [SimulationRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SimulationRun copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? runCode,
    String? strategyLabel,
    String? planCode,
    int? seed,
    bool? isBaseline,
    bool? isCounterfactual,
    int? snapshotStateVersion,
    double? downtimeMinutes,
    double? recoveryCost,
    double? orderCompletionMinutes,
    double? throughputUnitsPerHr,
    int? lateOrdersCount,
    double? qualityRiskScore,
    int? affectedOrdersCount,
    double? batchesFlaggedPercent,
    String? summary,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimulationRun',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'runCode': runCode,
      'strategyLabel': strategyLabel,
      if (planCode != null) 'planCode': planCode,
      'seed': seed,
      'isBaseline': isBaseline,
      'isCounterfactual': isCounterfactual,
      'snapshotStateVersion': snapshotStateVersion,
      'downtimeMinutes': downtimeMinutes,
      'recoveryCost': recoveryCost,
      'orderCompletionMinutes': orderCompletionMinutes,
      'throughputUnitsPerHr': throughputUnitsPerHr,
      'lateOrdersCount': lateOrdersCount,
      'qualityRiskScore': qualityRiskScore,
      'affectedOrdersCount': affectedOrdersCount,
      'batchesFlaggedPercent': batchesFlaggedPercent,
      'summary': summary,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimulationRun',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'runCode': runCode,
      'strategyLabel': strategyLabel,
      if (planCode != null) 'planCode': planCode,
      'seed': seed,
      'isBaseline': isBaseline,
      'isCounterfactual': isCounterfactual,
      'snapshotStateVersion': snapshotStateVersion,
      'downtimeMinutes': downtimeMinutes,
      'recoveryCost': recoveryCost,
      'orderCompletionMinutes': orderCompletionMinutes,
      'throughputUnitsPerHr': throughputUnitsPerHr,
      'lateOrdersCount': lateOrdersCount,
      'qualityRiskScore': qualityRiskScore,
      'affectedOrdersCount': affectedOrdersCount,
      'batchesFlaggedPercent': batchesFlaggedPercent,
      'summary': summary,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimulationRunImpl extends SimulationRun {
  _SimulationRunImpl({
    int? id,
    required int factoryId,
    String? incidentCode,
    required String runCode,
    required String strategyLabel,
    String? planCode,
    required int seed,
    required bool isBaseline,
    required bool isCounterfactual,
    required int snapshotStateVersion,
    required double downtimeMinutes,
    required double recoveryCost,
    required double orderCompletionMinutes,
    required double throughputUnitsPerHr,
    required int lateOrdersCount,
    required double qualityRiskScore,
    required int affectedOrdersCount,
    required double batchesFlaggedPercent,
    required String summary,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         runCode: runCode,
         strategyLabel: strategyLabel,
         planCode: planCode,
         seed: seed,
         isBaseline: isBaseline,
         isCounterfactual: isCounterfactual,
         snapshotStateVersion: snapshotStateVersion,
         downtimeMinutes: downtimeMinutes,
         recoveryCost: recoveryCost,
         orderCompletionMinutes: orderCompletionMinutes,
         throughputUnitsPerHr: throughputUnitsPerHr,
         lateOrdersCount: lateOrdersCount,
         qualityRiskScore: qualityRiskScore,
         affectedOrdersCount: affectedOrdersCount,
         batchesFlaggedPercent: batchesFlaggedPercent,
         summary: summary,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SimulationRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SimulationRun copyWith({
    Object? id = _Undefined,
    int? factoryId,
    Object? incidentCode = _Undefined,
    String? runCode,
    String? strategyLabel,
    Object? planCode = _Undefined,
    int? seed,
    bool? isBaseline,
    bool? isCounterfactual,
    int? snapshotStateVersion,
    double? downtimeMinutes,
    double? recoveryCost,
    double? orderCompletionMinutes,
    double? throughputUnitsPerHr,
    int? lateOrdersCount,
    double? qualityRiskScore,
    int? affectedOrdersCount,
    double? batchesFlaggedPercent,
    String? summary,
    DateTime? createdAt,
  }) {
    return SimulationRun(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode is String? ? incidentCode : this.incidentCode,
      runCode: runCode ?? this.runCode,
      strategyLabel: strategyLabel ?? this.strategyLabel,
      planCode: planCode is String? ? planCode : this.planCode,
      seed: seed ?? this.seed,
      isBaseline: isBaseline ?? this.isBaseline,
      isCounterfactual: isCounterfactual ?? this.isCounterfactual,
      snapshotStateVersion: snapshotStateVersion ?? this.snapshotStateVersion,
      downtimeMinutes: downtimeMinutes ?? this.downtimeMinutes,
      recoveryCost: recoveryCost ?? this.recoveryCost,
      orderCompletionMinutes:
          orderCompletionMinutes ?? this.orderCompletionMinutes,
      throughputUnitsPerHr: throughputUnitsPerHr ?? this.throughputUnitsPerHr,
      lateOrdersCount: lateOrdersCount ?? this.lateOrdersCount,
      qualityRiskScore: qualityRiskScore ?? this.qualityRiskScore,
      affectedOrdersCount: affectedOrdersCount ?? this.affectedOrdersCount,
      batchesFlaggedPercent:
          batchesFlaggedPercent ?? this.batchesFlaggedPercent,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
