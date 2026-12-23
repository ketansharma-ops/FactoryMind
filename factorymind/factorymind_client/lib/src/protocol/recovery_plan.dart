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

abstract class RecoveryPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryPlan._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.planCode,
    required this.strategyType,
    required this.title,
    required this.description,
    required this.targetMachineCode,
    this.backupMachineCode,
    this.requiredPartSku,
    required this.requiredPartQty,
    required this.isFeasible,
    required this.infeasibilityReasonsJson,
    required this.hardChecksJson,
    required this.estimatedDowntimeMin,
    required this.estimatedCost,
    required this.estimatedDelayMin,
    required this.estimatedThroughputLoss,
    required this.estimatedQualityRisk,
    required this.normalizedScore,
    required this.scoreBreakdownJson,
    required this.rankOrder,
    required this.isRecommended,
    required this.stateVersionSnapshot,
    required this.actionsJson,
    required this.rationale,
    required this.createdAt,
  });

  factory RecoveryPlan({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String planCode,
    required String strategyType,
    required String title,
    required String description,
    required String targetMachineCode,
    String? backupMachineCode,
    String? requiredPartSku,
    required int requiredPartQty,
    required bool isFeasible,
    required String infeasibilityReasonsJson,
    required String hardChecksJson,
    required double estimatedDowntimeMin,
    required double estimatedCost,
    required double estimatedDelayMin,
    required double estimatedThroughputLoss,
    required double estimatedQualityRisk,
    required double normalizedScore,
    required String scoreBreakdownJson,
    required int rankOrder,
    required bool isRecommended,
    required int stateVersionSnapshot,
    required String actionsJson,
    required String rationale,
    required DateTime createdAt,
  }) = _RecoveryPlanImpl;

  factory RecoveryPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryPlan(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      planCode: jsonSerialization['planCode'] as String,
      strategyType: jsonSerialization['strategyType'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      targetMachineCode: jsonSerialization['targetMachineCode'] as String,
      backupMachineCode: jsonSerialization['backupMachineCode'] as String?,
      requiredPartSku: jsonSerialization['requiredPartSku'] as String?,
      requiredPartQty: jsonSerialization['requiredPartQty'] as int,
      isFeasible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFeasible'],
      ),
      infeasibilityReasonsJson:
          jsonSerialization['infeasibilityReasonsJson'] as String,
      hardChecksJson: jsonSerialization['hardChecksJson'] as String,
      estimatedDowntimeMin: (jsonSerialization['estimatedDowntimeMin'] as num)
          .toDouble(),
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      estimatedDelayMin: (jsonSerialization['estimatedDelayMin'] as num)
          .toDouble(),
      estimatedThroughputLoss:
          (jsonSerialization['estimatedThroughputLoss'] as num).toDouble(),
      estimatedQualityRisk: (jsonSerialization['estimatedQualityRisk'] as num)
          .toDouble(),
      normalizedScore: (jsonSerialization['normalizedScore'] as num).toDouble(),
      scoreBreakdownJson: jsonSerialization['scoreBreakdownJson'] as String,
      rankOrder: jsonSerialization['rankOrder'] as int,
      isRecommended: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isRecommended'],
      ),
      stateVersionSnapshot: jsonSerialization['stateVersionSnapshot'] as int,
      actionsJson: jsonSerialization['actionsJson'] as String,
      rationale: jsonSerialization['rationale'] as String,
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

  String incidentCode;

  String planCode;

  String strategyType;

  String title;

  String description;

  String targetMachineCode;

  String? backupMachineCode;

  String? requiredPartSku;

  int requiredPartQty;

  bool isFeasible;

  String infeasibilityReasonsJson;

  String hardChecksJson;

  double estimatedDowntimeMin;

  double estimatedCost;

  double estimatedDelayMin;

  double estimatedThroughputLoss;

  double estimatedQualityRisk;

  double normalizedScore;

  String scoreBreakdownJson;

  int rankOrder;

  bool isRecommended;

  int stateVersionSnapshot;

  String actionsJson;

  String rationale;

  DateTime createdAt;

  /// Returns a shallow copy of this [RecoveryPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryPlan copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? planCode,
    String? strategyType,
    String? title,
    String? description,
    String? targetMachineCode,
    String? backupMachineCode,
    String? requiredPartSku,
    int? requiredPartQty,
    bool? isFeasible,
    String? infeasibilityReasonsJson,
    String? hardChecksJson,
    double? estimatedDowntimeMin,
    double? estimatedCost,
    double? estimatedDelayMin,
    double? estimatedThroughputLoss,
    double? estimatedQualityRisk,
    double? normalizedScore,
    String? scoreBreakdownJson,
    int? rankOrder,
    bool? isRecommended,
    int? stateVersionSnapshot,
    String? actionsJson,
    String? rationale,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryPlan',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'planCode': planCode,
      'strategyType': strategyType,
      'title': title,
      'description': description,
      'targetMachineCode': targetMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'isFeasible': isFeasible,
      'infeasibilityReasonsJson': infeasibilityReasonsJson,
      'hardChecksJson': hardChecksJson,
      'estimatedDowntimeMin': estimatedDowntimeMin,
      'estimatedCost': estimatedCost,
      'estimatedDelayMin': estimatedDelayMin,
      'estimatedThroughputLoss': estimatedThroughputLoss,
      'estimatedQualityRisk': estimatedQualityRisk,
      'normalizedScore': normalizedScore,
      'scoreBreakdownJson': scoreBreakdownJson,
      'rankOrder': rankOrder,
      'isRecommended': isRecommended,
      'stateVersionSnapshot': stateVersionSnapshot,
      'actionsJson': actionsJson,
      'rationale': rationale,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryPlan',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'planCode': planCode,
      'strategyType': strategyType,
      'title': title,
      'description': description,
      'targetMachineCode': targetMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'isFeasible': isFeasible,
      'infeasibilityReasonsJson': infeasibilityReasonsJson,
      'hardChecksJson': hardChecksJson,
      'estimatedDowntimeMin': estimatedDowntimeMin,
      'estimatedCost': estimatedCost,
      'estimatedDelayMin': estimatedDelayMin,
      'estimatedThroughputLoss': estimatedThroughputLoss,
      'estimatedQualityRisk': estimatedQualityRisk,
      'normalizedScore': normalizedScore,
      'scoreBreakdownJson': scoreBreakdownJson,
      'rankOrder': rankOrder,
      'isRecommended': isRecommended,
      'stateVersionSnapshot': stateVersionSnapshot,
      'actionsJson': actionsJson,
      'rationale': rationale,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryPlanImpl extends RecoveryPlan {
  _RecoveryPlanImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String planCode,
    required String strategyType,
    required String title,
    required String description,
    required String targetMachineCode,
    String? backupMachineCode,
    String? requiredPartSku,
    required int requiredPartQty,
    required bool isFeasible,
    required String infeasibilityReasonsJson,
    required String hardChecksJson,
    required double estimatedDowntimeMin,
    required double estimatedCost,
    required double estimatedDelayMin,
    required double estimatedThroughputLoss,
    required double estimatedQualityRisk,
    required double normalizedScore,
    required String scoreBreakdownJson,
    required int rankOrder,
    required bool isRecommended,
    required int stateVersionSnapshot,
    required String actionsJson,
    required String rationale,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         planCode: planCode,
         strategyType: strategyType,
         title: title,
         description: description,
         targetMachineCode: targetMachineCode,
         backupMachineCode: backupMachineCode,
         requiredPartSku: requiredPartSku,
         requiredPartQty: requiredPartQty,
         isFeasible: isFeasible,
         infeasibilityReasonsJson: infeasibilityReasonsJson,
         hardChecksJson: hardChecksJson,
         estimatedDowntimeMin: estimatedDowntimeMin,
         estimatedCost: estimatedCost,
         estimatedDelayMin: estimatedDelayMin,
         estimatedThroughputLoss: estimatedThroughputLoss,
         estimatedQualityRisk: estimatedQualityRisk,
         normalizedScore: normalizedScore,
         scoreBreakdownJson: scoreBreakdownJson,
         rankOrder: rankOrder,
         isRecommended: isRecommended,
         stateVersionSnapshot: stateVersionSnapshot,
         actionsJson: actionsJson,
         rationale: rationale,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecoveryPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryPlan copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? planCode,
    String? strategyType,
    String? title,
    String? description,
    String? targetMachineCode,
    Object? backupMachineCode = _Undefined,
    Object? requiredPartSku = _Undefined,
    int? requiredPartQty,
    bool? isFeasible,
    String? infeasibilityReasonsJson,
    String? hardChecksJson,
    double? estimatedDowntimeMin,
    double? estimatedCost,
    double? estimatedDelayMin,
    double? estimatedThroughputLoss,
    double? estimatedQualityRisk,
    double? normalizedScore,
    String? scoreBreakdownJson,
    int? rankOrder,
    bool? isRecommended,
    int? stateVersionSnapshot,
    String? actionsJson,
    String? rationale,
    DateTime? createdAt,
  }) {
    return RecoveryPlan(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      planCode: planCode ?? this.planCode,
      strategyType: strategyType ?? this.strategyType,
      title: title ?? this.title,
      description: description ?? this.description,
      targetMachineCode: targetMachineCode ?? this.targetMachineCode,
      backupMachineCode: backupMachineCode is String?
          ? backupMachineCode
          : this.backupMachineCode,
      requiredPartSku: requiredPartSku is String?
          ? requiredPartSku
          : this.requiredPartSku,
      requiredPartQty: requiredPartQty ?? this.requiredPartQty,
      isFeasible: isFeasible ?? this.isFeasible,
      infeasibilityReasonsJson:
          infeasibilityReasonsJson ?? this.infeasibilityReasonsJson,
      hardChecksJson: hardChecksJson ?? this.hardChecksJson,
      estimatedDowntimeMin: estimatedDowntimeMin ?? this.estimatedDowntimeMin,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      estimatedDelayMin: estimatedDelayMin ?? this.estimatedDelayMin,
      estimatedThroughputLoss:
          estimatedThroughputLoss ?? this.estimatedThroughputLoss,
      estimatedQualityRisk: estimatedQualityRisk ?? this.estimatedQualityRisk,
      normalizedScore: normalizedScore ?? this.normalizedScore,
      scoreBreakdownJson: scoreBreakdownJson ?? this.scoreBreakdownJson,
      rankOrder: rankOrder ?? this.rankOrder,
      isRecommended: isRecommended ?? this.isRecommended,
      stateVersionSnapshot: stateVersionSnapshot ?? this.stateVersionSnapshot,
      actionsJson: actionsJson ?? this.actionsJson,
      rationale: rationale ?? this.rationale,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
