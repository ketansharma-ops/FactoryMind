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

abstract class SimulationRun
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      isBaseline: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isBaseline'],
      ),
      isCounterfactual: _is.BoolJsonExtension.fromJson(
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = SimulationRunTable();

  static const db = SimulationRunRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SimulationRun]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static SimulationRunInclude include() {
    return SimulationRunInclude._();
  }

  static SimulationRunIncludeList includeList({
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    SimulationRunInclude? include,
  }) {
    return SimulationRunIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class SimulationRunUpdateTable extends _is.UpdateTable<SimulationRunTable> {
  SimulationRunUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> incidentCode(String? value) =>
      _is.ColumnValue(
        table.incidentCode,
        value,
      );

  _is.ColumnValue<String, String> runCode(String value) => _is.ColumnValue(
    table.runCode,
    value,
  );

  _is.ColumnValue<String, String> strategyLabel(String value) =>
      _is.ColumnValue(
        table.strategyLabel,
        value,
      );

  _is.ColumnValue<String, String> planCode(String? value) => _is.ColumnValue(
    table.planCode,
    value,
  );

  _is.ColumnValue<int, int> seed(int value) => _is.ColumnValue(
    table.seed,
    value,
  );

  _is.ColumnValue<bool, bool> isBaseline(bool value) => _is.ColumnValue(
    table.isBaseline,
    value,
  );

  _is.ColumnValue<bool, bool> isCounterfactual(bool value) => _is.ColumnValue(
    table.isCounterfactual,
    value,
  );

  _is.ColumnValue<int, int> snapshotStateVersion(int value) => _is.ColumnValue(
    table.snapshotStateVersion,
    value,
  );

  _is.ColumnValue<double, double> downtimeMinutes(double value) =>
      _is.ColumnValue(
        table.downtimeMinutes,
        value,
      );

  _is.ColumnValue<double, double> recoveryCost(double value) => _is.ColumnValue(
    table.recoveryCost,
    value,
  );

  _is.ColumnValue<double, double> orderCompletionMinutes(double value) =>
      _is.ColumnValue(
        table.orderCompletionMinutes,
        value,
      );

  _is.ColumnValue<double, double> throughputUnitsPerHr(double value) =>
      _is.ColumnValue(
        table.throughputUnitsPerHr,
        value,
      );

  _is.ColumnValue<int, int> lateOrdersCount(int value) => _is.ColumnValue(
    table.lateOrdersCount,
    value,
  );

  _is.ColumnValue<double, double> qualityRiskScore(double value) =>
      _is.ColumnValue(
        table.qualityRiskScore,
        value,
      );

  _is.ColumnValue<int, int> affectedOrdersCount(int value) => _is.ColumnValue(
    table.affectedOrdersCount,
    value,
  );

  _is.ColumnValue<double, double> batchesFlaggedPercent(double value) =>
      _is.ColumnValue(
        table.batchesFlaggedPercent,
        value,
      );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SimulationRunTable extends _is.Table<int?> {
  SimulationRunTable({super.tableRelation})
    : super(tableName: 'simulation_run') {
    updateTable = SimulationRunUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    incidentCode = _is.ColumnString(
      'incidentCode',
      this,
    );
    runCode = _is.ColumnString(
      'runCode',
      this,
    );
    strategyLabel = _is.ColumnString(
      'strategyLabel',
      this,
    );
    planCode = _is.ColumnString(
      'planCode',
      this,
    );
    seed = _is.ColumnInt(
      'seed',
      this,
    );
    isBaseline = _is.ColumnBool(
      'isBaseline',
      this,
    );
    isCounterfactual = _is.ColumnBool(
      'isCounterfactual',
      this,
    );
    snapshotStateVersion = _is.ColumnInt(
      'snapshotStateVersion',
      this,
    );
    downtimeMinutes = _is.ColumnDouble(
      'downtimeMinutes',
      this,
    );
    recoveryCost = _is.ColumnDouble(
      'recoveryCost',
      this,
    );
    orderCompletionMinutes = _is.ColumnDouble(
      'orderCompletionMinutes',
      this,
    );
    throughputUnitsPerHr = _is.ColumnDouble(
      'throughputUnitsPerHr',
      this,
    );
    lateOrdersCount = _is.ColumnInt(
      'lateOrdersCount',
      this,
    );
    qualityRiskScore = _is.ColumnDouble(
      'qualityRiskScore',
      this,
    );
    affectedOrdersCount = _is.ColumnInt(
      'affectedOrdersCount',
      this,
    );
    batchesFlaggedPercent = _is.ColumnDouble(
      'batchesFlaggedPercent',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final SimulationRunUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString incidentCode;

  late final _is.ColumnString runCode;

  late final _is.ColumnString strategyLabel;

  late final _is.ColumnString planCode;

  late final _is.ColumnInt seed;

  late final _is.ColumnBool isBaseline;

  late final _is.ColumnBool isCounterfactual;

  late final _is.ColumnInt snapshotStateVersion;

  late final _is.ColumnDouble downtimeMinutes;

  late final _is.ColumnDouble recoveryCost;

  late final _is.ColumnDouble orderCompletionMinutes;

  late final _is.ColumnDouble throughputUnitsPerHr;

  late final _is.ColumnInt lateOrdersCount;

  late final _is.ColumnDouble qualityRiskScore;

  late final _is.ColumnInt affectedOrdersCount;

  late final _is.ColumnDouble batchesFlaggedPercent;

  late final _is.ColumnString summary;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    incidentCode,
    runCode,
    strategyLabel,
    planCode,
    seed,
    isBaseline,
    isCounterfactual,
    snapshotStateVersion,
    downtimeMinutes,
    recoveryCost,
    orderCompletionMinutes,
    throughputUnitsPerHr,
    lateOrdersCount,
    qualityRiskScore,
    affectedOrdersCount,
    batchesFlaggedPercent,
    summary,
    createdAt,
  ];
}

class SimulationRunInclude extends _is.IncludeObject {
  SimulationRunInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SimulationRun.t;
}

class SimulationRunIncludeList extends _is.IncludeList {
  SimulationRunIncludeList._({
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SimulationRun.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SimulationRun.t;
}

class SimulationRunRepository {
  const SimulationRunRepository._();

  /// Returns a list of [SimulationRun]s matching the given query parameters.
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
  Future<List<SimulationRun>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SimulationRun>(
      where: where?.call(SimulationRun.t),
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SimulationRun]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SimulationRun.t`.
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
  _ida.Stream<List<SimulationRun>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SimulationRun>(
      where: where?.call(SimulationRun.t),
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SimulationRun] matching the given query parameters.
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
  Future<SimulationRun?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    int? offset,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SimulationRun>(
      where: where?.call(SimulationRun.t),
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SimulationRun] by its [id] or null if no such row exists.
  Future<SimulationRun?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SimulationRun>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SimulationRun]s in the list and returns the inserted rows.
  ///
  /// The returned [SimulationRun]s will have their `id` fields set.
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
  Future<List<SimulationRun>> insert(
    _is.DatabaseSession session,
    List<SimulationRun> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SimulationRun>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SimulationRun] and returns the inserted row.
  ///
  /// The returned [SimulationRun] will have its `id` field set.
  Future<SimulationRun> insertRow(
    _is.DatabaseSession session,
    SimulationRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SimulationRun>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SimulationRun]s in the list and returns the resulting rows.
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
  /// The returned [SimulationRun]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationRun>> upsert(
    _is.DatabaseSession session,
    List<SimulationRun> rows, {
    required _is.ColumnSelections<SimulationRunTable> conflictColumns,
    _is.ColumnSelections<SimulationRunTable>? updateColumns,
    _is.WhereExpressionBuilder<SimulationRunTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SimulationRun>(
      rows,
      conflictColumns: conflictColumns(SimulationRun.t),
      updateColumns: updateColumns?.call(SimulationRun.t),
      updateWhere: updateWhere?.call(SimulationRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SimulationRun] and returns the resulting row.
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
  /// The returned [SimulationRun] will have its `id` field set.
  Future<SimulationRun?> upsertRow(
    _is.DatabaseSession session,
    SimulationRun row, {
    required _is.ColumnSelections<SimulationRunTable> conflictColumns,
    _is.ColumnSelections<SimulationRunTable>? updateColumns,
    _is.WhereExpressionBuilder<SimulationRunTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SimulationRun>(
      row,
      conflictColumns: conflictColumns(SimulationRun.t),
      updateColumns: updateColumns?.call(SimulationRun.t),
      updateWhere: updateWhere?.call(SimulationRun.t),
      transaction: transaction,
    );
  }

  /// Updates all [SimulationRun]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationRun>> update(
    _is.DatabaseSession session,
    List<SimulationRun> rows, {
    _is.ColumnSelections<SimulationRunTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SimulationRun>(
      rows,
      columns: columns?.call(SimulationRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SimulationRun]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SimulationRun> updateRow(
    _is.DatabaseSession session,
    SimulationRun row, {
    _is.ColumnSelections<SimulationRunTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SimulationRun>(
      row,
      columns: columns?.call(SimulationRun.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SimulationRun] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SimulationRun?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SimulationRunUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SimulationRun>(
      id,
      columnValues: columnValues(SimulationRun.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SimulationRun]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationRun>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SimulationRunUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SimulationRunTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SimulationRun>(
      columnValues: columnValues(SimulationRun.t.updateTable),
      where: where(SimulationRun.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SimulationRun]s in the list and returns the deleted rows.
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
  Future<List<SimulationRun>> delete(
    _is.DatabaseSession session,
    List<SimulationRun> rows, {
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SimulationRun>(
      rows,
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SimulationRun].
  Future<SimulationRun> deleteRow(
    _is.DatabaseSession session,
    SimulationRun row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SimulationRun>(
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
  Future<List<SimulationRun>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimulationRunTable> where,
    _is.OrderByBuilder<SimulationRunTable>? orderBy,
    _is.OrderByListBuilder<SimulationRunTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SimulationRun>(
      where: where(SimulationRun.t),
      orderBy: orderBy?.call(SimulationRun.t),
      orderByList: orderByList?.call(SimulationRun.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationRunTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SimulationRun>(
      where: where?.call(SimulationRun.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SimulationRun] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimulationRunTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SimulationRun>(
      where: where(SimulationRun.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
