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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class RecoveryPlan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      isFeasible: _is.BoolJsonExtension.fromJson(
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
      isRecommended: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isRecommended'],
      ),
      stateVersionSnapshot: jsonSerialization['stateVersionSnapshot'] as int,
      actionsJson: jsonSerialization['actionsJson'] as String,
      rationale: jsonSerialization['rationale'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RecoveryPlanTable();

  static const db = RecoveryPlanRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecoveryPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RecoveryPlanInclude include() {
    return RecoveryPlanInclude._();
  }

  static RecoveryPlanIncludeList includeList({
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    RecoveryPlanInclude? include,
  }) {
    return RecoveryPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RecoveryPlanUpdateTable extends _is.UpdateTable<RecoveryPlanTable> {
  RecoveryPlanUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> incidentCode(String value) => _is.ColumnValue(
    table.incidentCode,
    value,
  );

  _is.ColumnValue<String, String> planCode(String value) => _is.ColumnValue(
    table.planCode,
    value,
  );

  _is.ColumnValue<String, String> strategyType(String value) => _is.ColumnValue(
    table.strategyType,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> targetMachineCode(String value) =>
      _is.ColumnValue(
        table.targetMachineCode,
        value,
      );

  _is.ColumnValue<String, String> backupMachineCode(String? value) =>
      _is.ColumnValue(
        table.backupMachineCode,
        value,
      );

  _is.ColumnValue<String, String> requiredPartSku(String? value) =>
      _is.ColumnValue(
        table.requiredPartSku,
        value,
      );

  _is.ColumnValue<int, int> requiredPartQty(int value) => _is.ColumnValue(
    table.requiredPartQty,
    value,
  );

  _is.ColumnValue<bool, bool> isFeasible(bool value) => _is.ColumnValue(
    table.isFeasible,
    value,
  );

  _is.ColumnValue<String, String> infeasibilityReasonsJson(String value) =>
      _is.ColumnValue(
        table.infeasibilityReasonsJson,
        value,
      );

  _is.ColumnValue<String, String> hardChecksJson(String value) =>
      _is.ColumnValue(
        table.hardChecksJson,
        value,
      );

  _is.ColumnValue<double, double> estimatedDowntimeMin(double value) =>
      _is.ColumnValue(
        table.estimatedDowntimeMin,
        value,
      );

  _is.ColumnValue<double, double> estimatedCost(double value) =>
      _is.ColumnValue(
        table.estimatedCost,
        value,
      );

  _is.ColumnValue<double, double> estimatedDelayMin(double value) =>
      _is.ColumnValue(
        table.estimatedDelayMin,
        value,
      );

  _is.ColumnValue<double, double> estimatedThroughputLoss(double value) =>
      _is.ColumnValue(
        table.estimatedThroughputLoss,
        value,
      );

  _is.ColumnValue<double, double> estimatedQualityRisk(double value) =>
      _is.ColumnValue(
        table.estimatedQualityRisk,
        value,
      );

  _is.ColumnValue<double, double> normalizedScore(double value) =>
      _is.ColumnValue(
        table.normalizedScore,
        value,
      );

  _is.ColumnValue<String, String> scoreBreakdownJson(String value) =>
      _is.ColumnValue(
        table.scoreBreakdownJson,
        value,
      );

  _is.ColumnValue<int, int> rankOrder(int value) => _is.ColumnValue(
    table.rankOrder,
    value,
  );

  _is.ColumnValue<bool, bool> isRecommended(bool value) => _is.ColumnValue(
    table.isRecommended,
    value,
  );

  _is.ColumnValue<int, int> stateVersionSnapshot(int value) => _is.ColumnValue(
    table.stateVersionSnapshot,
    value,
  );

  _is.ColumnValue<String, String> actionsJson(String value) => _is.ColumnValue(
    table.actionsJson,
    value,
  );

  _is.ColumnValue<String, String> rationale(String value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RecoveryPlanTable extends _is.Table<int?> {
  RecoveryPlanTable({super.tableRelation}) : super(tableName: 'recovery_plan') {
    updateTable = RecoveryPlanUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    incidentCode = _is.ColumnString(
      'incidentCode',
      this,
    );
    planCode = _is.ColumnString(
      'planCode',
      this,
    );
    strategyType = _is.ColumnString(
      'strategyType',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    targetMachineCode = _is.ColumnString(
      'targetMachineCode',
      this,
    );
    backupMachineCode = _is.ColumnString(
      'backupMachineCode',
      this,
    );
    requiredPartSku = _is.ColumnString(
      'requiredPartSku',
      this,
    );
    requiredPartQty = _is.ColumnInt(
      'requiredPartQty',
      this,
    );
    isFeasible = _is.ColumnBool(
      'isFeasible',
      this,
    );
    infeasibilityReasonsJson = _is.ColumnString(
      'infeasibilityReasonsJson',
      this,
    );
    hardChecksJson = _is.ColumnString(
      'hardChecksJson',
      this,
    );
    estimatedDowntimeMin = _is.ColumnDouble(
      'estimatedDowntimeMin',
      this,
    );
    estimatedCost = _is.ColumnDouble(
      'estimatedCost',
      this,
    );
    estimatedDelayMin = _is.ColumnDouble(
      'estimatedDelayMin',
      this,
    );
    estimatedThroughputLoss = _is.ColumnDouble(
      'estimatedThroughputLoss',
      this,
    );
    estimatedQualityRisk = _is.ColumnDouble(
      'estimatedQualityRisk',
      this,
    );
    normalizedScore = _is.ColumnDouble(
      'normalizedScore',
      this,
    );
    scoreBreakdownJson = _is.ColumnString(
      'scoreBreakdownJson',
      this,
    );
    rankOrder = _is.ColumnInt(
      'rankOrder',
      this,
    );
    isRecommended = _is.ColumnBool(
      'isRecommended',
      this,
    );
    stateVersionSnapshot = _is.ColumnInt(
      'stateVersionSnapshot',
      this,
    );
    actionsJson = _is.ColumnString(
      'actionsJson',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RecoveryPlanUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString incidentCode;

  late final _is.ColumnString planCode;

  late final _is.ColumnString strategyType;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString targetMachineCode;

  late final _is.ColumnString backupMachineCode;

  late final _is.ColumnString requiredPartSku;

  late final _is.ColumnInt requiredPartQty;

  late final _is.ColumnBool isFeasible;

  late final _is.ColumnString infeasibilityReasonsJson;

  late final _is.ColumnString hardChecksJson;

  late final _is.ColumnDouble estimatedDowntimeMin;

  late final _is.ColumnDouble estimatedCost;

  late final _is.ColumnDouble estimatedDelayMin;

  late final _is.ColumnDouble estimatedThroughputLoss;

  late final _is.ColumnDouble estimatedQualityRisk;

  late final _is.ColumnDouble normalizedScore;

  late final _is.ColumnString scoreBreakdownJson;

  late final _is.ColumnInt rankOrder;

  late final _is.ColumnBool isRecommended;

  late final _is.ColumnInt stateVersionSnapshot;

  late final _is.ColumnString actionsJson;

  late final _is.ColumnString rationale;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    incidentCode,
    planCode,
    strategyType,
    title,
    description,
    targetMachineCode,
    backupMachineCode,
    requiredPartSku,
    requiredPartQty,
    isFeasible,
    infeasibilityReasonsJson,
    hardChecksJson,
    estimatedDowntimeMin,
    estimatedCost,
    estimatedDelayMin,
    estimatedThroughputLoss,
    estimatedQualityRisk,
    normalizedScore,
    scoreBreakdownJson,
    rankOrder,
    isRecommended,
    stateVersionSnapshot,
    actionsJson,
    rationale,
    createdAt,
  ];
}

class RecoveryPlanInclude extends _is.IncludeObject {
  RecoveryPlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecoveryPlan.t;
}

class RecoveryPlanIncludeList extends _is.IncludeList {
  RecoveryPlanIncludeList._({
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecoveryPlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecoveryPlan.t;
}

class RecoveryPlanRepository {
  const RecoveryPlanRepository._();

  /// Returns a list of [RecoveryPlan]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RecoveryPlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecoveryPlan]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RecoveryPlan.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RecoveryPlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecoveryPlan] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RecoveryPlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecoveryPlan] by its [id] or null if no such row exists.
  Future<RecoveryPlan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecoveryPlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecoveryPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [RecoveryPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> insert(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecoveryPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecoveryPlan] and returns the inserted row.
  ///
  /// The returned [RecoveryPlan] will have its `id` field set.
  Future<RecoveryPlan> insertRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecoveryPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecoveryPlan]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RecoveryPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> upsert(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    required _is.ColumnSelections<RecoveryPlanTable> conflictColumns,
    _is.ColumnSelections<RecoveryPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryPlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecoveryPlan>(
      rows,
      conflictColumns: conflictColumns(RecoveryPlan.t),
      updateColumns: updateColumns?.call(RecoveryPlan.t),
      updateWhere: updateWhere?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecoveryPlan] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RecoveryPlan] will have its `id` field set.
  Future<RecoveryPlan?> upsertRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    required _is.ColumnSelections<RecoveryPlanTable> conflictColumns,
    _is.ColumnSelections<RecoveryPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryPlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecoveryPlan>(
      row,
      conflictColumns: conflictColumns(RecoveryPlan.t),
      updateColumns: updateColumns?.call(RecoveryPlan.t),
      updateWhere: updateWhere?.call(RecoveryPlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> update(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.ColumnSelections<RecoveryPlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecoveryPlan>(
      rows,
      columns: columns?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecoveryPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecoveryPlan> updateRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.ColumnSelections<RecoveryPlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecoveryPlan>(
      row,
      columns: columns?.call(RecoveryPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecoveryPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecoveryPlan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecoveryPlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecoveryPlan>(
      id,
      columnValues: columnValues(RecoveryPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecoveryPlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecoveryPlan>(
      columnValues: columnValues(RecoveryPlan.t.updateTable),
      where: where(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecoveryPlan]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> delete(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecoveryPlan>(
      rows,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecoveryPlan].
  Future<RecoveryPlan> deleteRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecoveryPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecoveryPlan>(
      where: where(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecoveryPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecoveryPlan>(
      where: where(RecoveryPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
