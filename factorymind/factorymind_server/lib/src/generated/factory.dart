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

abstract class Factory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Factory._({
    this.id,
    required this.name,
    required this.code,
    required this.seed,
    required this.simTick,
    required this.simMinutes,
    required this.isRunning,
    required this.speedMultiplier,
    required this.stateVersion,
    required this.weightDowntime,
    required this.weightCost,
    required this.weightDelay,
    required this.weightThroughput,
    required this.weightQuality,
    this.activeScenarioKey,
    required this.llmEnabled,
    required this.updatedAt,
  });

  factory Factory({
    int? id,
    required String name,
    required String code,
    required int seed,
    required int simTick,
    required double simMinutes,
    required bool isRunning,
    required double speedMultiplier,
    required int stateVersion,
    required double weightDowntime,
    required double weightCost,
    required double weightDelay,
    required double weightThroughput,
    required double weightQuality,
    String? activeScenarioKey,
    required bool llmEnabled,
    required DateTime updatedAt,
  }) = _FactoryImpl;

  factory Factory.fromJson(Map<String, dynamic> jsonSerialization) {
    return Factory(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      seed: jsonSerialization['seed'] as int,
      simTick: jsonSerialization['simTick'] as int,
      simMinutes: (jsonSerialization['simMinutes'] as num).toDouble(),
      isRunning: _is.BoolJsonExtension.fromJson(jsonSerialization['isRunning']),
      speedMultiplier: (jsonSerialization['speedMultiplier'] as num).toDouble(),
      stateVersion: jsonSerialization['stateVersion'] as int,
      weightDowntime: (jsonSerialization['weightDowntime'] as num).toDouble(),
      weightCost: (jsonSerialization['weightCost'] as num).toDouble(),
      weightDelay: (jsonSerialization['weightDelay'] as num).toDouble(),
      weightThroughput: (jsonSerialization['weightThroughput'] as num)
          .toDouble(),
      weightQuality: (jsonSerialization['weightQuality'] as num).toDouble(),
      activeScenarioKey: jsonSerialization['activeScenarioKey'] as String?,
      llmEnabled: _is.BoolJsonExtension.fromJson(
        jsonSerialization['llmEnabled'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = FactoryTable();

  static const db = FactoryRepository._();

  @override
  int? id;

  String name;

  String code;

  int seed;

  int simTick;

  double simMinutes;

  bool isRunning;

  double speedMultiplier;

  int stateVersion;

  double weightDowntime;

  double weightCost;

  double weightDelay;

  double weightThroughput;

  double weightQuality;

  String? activeScenarioKey;

  bool llmEnabled;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Factory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Factory copyWith({
    int? id,
    String? name,
    String? code,
    int? seed,
    int? simTick,
    double? simMinutes,
    bool? isRunning,
    double? speedMultiplier,
    int? stateVersion,
    double? weightDowntime,
    double? weightCost,
    double? weightDelay,
    double? weightThroughput,
    double? weightQuality,
    String? activeScenarioKey,
    bool? llmEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Factory',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'seed': seed,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'isRunning': isRunning,
      'speedMultiplier': speedMultiplier,
      'stateVersion': stateVersion,
      'weightDowntime': weightDowntime,
      'weightCost': weightCost,
      'weightDelay': weightDelay,
      'weightThroughput': weightThroughput,
      'weightQuality': weightQuality,
      if (activeScenarioKey != null) 'activeScenarioKey': activeScenarioKey,
      'llmEnabled': llmEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Factory',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'seed': seed,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'isRunning': isRunning,
      'speedMultiplier': speedMultiplier,
      'stateVersion': stateVersion,
      'weightDowntime': weightDowntime,
      'weightCost': weightCost,
      'weightDelay': weightDelay,
      'weightThroughput': weightThroughput,
      'weightQuality': weightQuality,
      if (activeScenarioKey != null) 'activeScenarioKey': activeScenarioKey,
      'llmEnabled': llmEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FactoryInclude include() {
    return FactoryInclude._();
  }

  static FactoryIncludeList includeList({
    _is.WhereExpressionBuilder<FactoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    FactoryInclude? include,
  }) {
    return FactoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FactoryImpl extends Factory {
  _FactoryImpl({
    int? id,
    required String name,
    required String code,
    required int seed,
    required int simTick,
    required double simMinutes,
    required bool isRunning,
    required double speedMultiplier,
    required int stateVersion,
    required double weightDowntime,
    required double weightCost,
    required double weightDelay,
    required double weightThroughput,
    required double weightQuality,
    String? activeScenarioKey,
    required bool llmEnabled,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         name: name,
         code: code,
         seed: seed,
         simTick: simTick,
         simMinutes: simMinutes,
         isRunning: isRunning,
         speedMultiplier: speedMultiplier,
         stateVersion: stateVersion,
         weightDowntime: weightDowntime,
         weightCost: weightCost,
         weightDelay: weightDelay,
         weightThroughput: weightThroughput,
         weightQuality: weightQuality,
         activeScenarioKey: activeScenarioKey,
         llmEnabled: llmEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Factory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Factory copyWith({
    Object? id = _Undefined,
    String? name,
    String? code,
    int? seed,
    int? simTick,
    double? simMinutes,
    bool? isRunning,
    double? speedMultiplier,
    int? stateVersion,
    double? weightDowntime,
    double? weightCost,
    double? weightDelay,
    double? weightThroughput,
    double? weightQuality,
    Object? activeScenarioKey = _Undefined,
    bool? llmEnabled,
    DateTime? updatedAt,
  }) {
    return Factory(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      seed: seed ?? this.seed,
      simTick: simTick ?? this.simTick,
      simMinutes: simMinutes ?? this.simMinutes,
      isRunning: isRunning ?? this.isRunning,
      speedMultiplier: speedMultiplier ?? this.speedMultiplier,
      stateVersion: stateVersion ?? this.stateVersion,
      weightDowntime: weightDowntime ?? this.weightDowntime,
      weightCost: weightCost ?? this.weightCost,
      weightDelay: weightDelay ?? this.weightDelay,
      weightThroughput: weightThroughput ?? this.weightThroughput,
      weightQuality: weightQuality ?? this.weightQuality,
      activeScenarioKey: activeScenarioKey is String?
          ? activeScenarioKey
          : this.activeScenarioKey,
      llmEnabled: llmEnabled ?? this.llmEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FactoryUpdateTable extends _is.UpdateTable<FactoryTable> {
  FactoryUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<int, int> seed(int value) => _is.ColumnValue(
    table.seed,
    value,
  );

  _is.ColumnValue<int, int> simTick(int value) => _is.ColumnValue(
    table.simTick,
    value,
  );

  _is.ColumnValue<double, double> simMinutes(double value) => _is.ColumnValue(
    table.simMinutes,
    value,
  );

  _is.ColumnValue<bool, bool> isRunning(bool value) => _is.ColumnValue(
    table.isRunning,
    value,
  );

  _is.ColumnValue<double, double> speedMultiplier(double value) =>
      _is.ColumnValue(
        table.speedMultiplier,
        value,
      );

  _is.ColumnValue<int, int> stateVersion(int value) => _is.ColumnValue(
    table.stateVersion,
    value,
  );

  _is.ColumnValue<double, double> weightDowntime(double value) =>
      _is.ColumnValue(
        table.weightDowntime,
        value,
      );

  _is.ColumnValue<double, double> weightCost(double value) => _is.ColumnValue(
    table.weightCost,
    value,
  );

  _is.ColumnValue<double, double> weightDelay(double value) => _is.ColumnValue(
    table.weightDelay,
    value,
  );

  _is.ColumnValue<double, double> weightThroughput(double value) =>
      _is.ColumnValue(
        table.weightThroughput,
        value,
      );

  _is.ColumnValue<double, double> weightQuality(double value) =>
      _is.ColumnValue(
        table.weightQuality,
        value,
      );

  _is.ColumnValue<String, String> activeScenarioKey(String? value) =>
      _is.ColumnValue(
        table.activeScenarioKey,
        value,
      );

  _is.ColumnValue<bool, bool> llmEnabled(bool value) => _is.ColumnValue(
    table.llmEnabled,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class FactoryTable extends _is.Table<int?> {
  FactoryTable({super.tableRelation}) : super(tableName: 'factory') {
    updateTable = FactoryUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    seed = _is.ColumnInt(
      'seed',
      this,
    );
    simTick = _is.ColumnInt(
      'simTick',
      this,
    );
    simMinutes = _is.ColumnDouble(
      'simMinutes',
      this,
    );
    isRunning = _is.ColumnBool(
      'isRunning',
      this,
    );
    speedMultiplier = _is.ColumnDouble(
      'speedMultiplier',
      this,
    );
    stateVersion = _is.ColumnInt(
      'stateVersion',
      this,
    );
    weightDowntime = _is.ColumnDouble(
      'weightDowntime',
      this,
    );
    weightCost = _is.ColumnDouble(
      'weightCost',
      this,
    );
    weightDelay = _is.ColumnDouble(
      'weightDelay',
      this,
    );
    weightThroughput = _is.ColumnDouble(
      'weightThroughput',
      this,
    );
    weightQuality = _is.ColumnDouble(
      'weightQuality',
      this,
    );
    activeScenarioKey = _is.ColumnString(
      'activeScenarioKey',
      this,
    );
    llmEnabled = _is.ColumnBool(
      'llmEnabled',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final FactoryUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString code;

  late final _is.ColumnInt seed;

  late final _is.ColumnInt simTick;

  late final _is.ColumnDouble simMinutes;

  late final _is.ColumnBool isRunning;

  late final _is.ColumnDouble speedMultiplier;

  late final _is.ColumnInt stateVersion;

  late final _is.ColumnDouble weightDowntime;

  late final _is.ColumnDouble weightCost;

  late final _is.ColumnDouble weightDelay;

  late final _is.ColumnDouble weightThroughput;

  late final _is.ColumnDouble weightQuality;

  late final _is.ColumnString activeScenarioKey;

  late final _is.ColumnBool llmEnabled;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    code,
    seed,
    simTick,
    simMinutes,
    isRunning,
    speedMultiplier,
    stateVersion,
    weightDowntime,
    weightCost,
    weightDelay,
    weightThroughput,
    weightQuality,
    activeScenarioKey,
    llmEnabled,
    updatedAt,
  ];
}

class FactoryInclude extends _is.IncludeObject {
  FactoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Factory.t;
}

class FactoryIncludeList extends _is.IncludeList {
  FactoryIncludeList._({
    _is.WhereExpressionBuilder<FactoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Factory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Factory.t;
}

class FactoryRepository {
  const FactoryRepository._();

  /// Returns a list of [Factory]s matching the given query parameters.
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
  Future<List<Factory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FactoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Factory>(
      where: where?.call(Factory.t),
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Factory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Factory.t`.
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
  _ida.Stream<List<Factory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FactoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Factory>(
      where: where?.call(Factory.t),
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Factory] matching the given query parameters.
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
  Future<Factory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FactoryTable>? where,
    int? offset,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Factory>(
      where: where?.call(Factory.t),
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Factory] by its [id] or null if no such row exists.
  Future<Factory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Factory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Factory]s in the list and returns the inserted rows.
  ///
  /// The returned [Factory]s will have their `id` fields set.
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
  Future<List<Factory>> insert(
    _is.DatabaseSession session,
    List<Factory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Factory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Factory] and returns the inserted row.
  ///
  /// The returned [Factory] will have its `id` field set.
  Future<Factory> insertRow(
    _is.DatabaseSession session,
    Factory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Factory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Factory]s in the list and returns the resulting rows.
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
  /// The returned [Factory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Factory>> upsert(
    _is.DatabaseSession session,
    List<Factory> rows, {
    required _is.ColumnSelections<FactoryTable> conflictColumns,
    _is.ColumnSelections<FactoryTable>? updateColumns,
    _is.WhereExpressionBuilder<FactoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Factory>(
      rows,
      conflictColumns: conflictColumns(Factory.t),
      updateColumns: updateColumns?.call(Factory.t),
      updateWhere: updateWhere?.call(Factory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Factory] and returns the resulting row.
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
  /// The returned [Factory] will have its `id` field set.
  Future<Factory?> upsertRow(
    _is.DatabaseSession session,
    Factory row, {
    required _is.ColumnSelections<FactoryTable> conflictColumns,
    _is.ColumnSelections<FactoryTable>? updateColumns,
    _is.WhereExpressionBuilder<FactoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Factory>(
      row,
      conflictColumns: conflictColumns(Factory.t),
      updateColumns: updateColumns?.call(Factory.t),
      updateWhere: updateWhere?.call(Factory.t),
      transaction: transaction,
    );
  }

  /// Updates all [Factory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Factory>> update(
    _is.DatabaseSession session,
    List<Factory> rows, {
    _is.ColumnSelections<FactoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Factory>(
      rows,
      columns: columns?.call(Factory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Factory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Factory> updateRow(
    _is.DatabaseSession session,
    Factory row, {
    _is.ColumnSelections<FactoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Factory>(
      row,
      columns: columns?.call(Factory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Factory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Factory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FactoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Factory>(
      id,
      columnValues: columnValues(Factory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Factory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Factory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FactoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FactoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Factory>(
      columnValues: columnValues(Factory.t.updateTable),
      where: where(Factory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Factory]s in the list and returns the deleted rows.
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
  Future<List<Factory>> delete(
    _is.DatabaseSession session,
    List<Factory> rows, {
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Factory>(
      rows,
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Factory].
  Future<Factory> deleteRow(
    _is.DatabaseSession session,
    Factory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Factory>(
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
  Future<List<Factory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FactoryTable> where,
    _is.OrderByBuilder<FactoryTable>? orderBy,
    _is.OrderByListBuilder<FactoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Factory>(
      where: where(Factory.t),
      orderBy: orderBy?.call(Factory.t),
      orderByList: orderByList?.call(Factory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FactoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Factory>(
      where: where?.call(Factory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Factory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FactoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Factory>(
      where: where(Factory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
