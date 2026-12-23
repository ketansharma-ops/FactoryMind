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

abstract class SimulationMetric
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SimulationMetric._({
    this.id,
    required this.factoryId,
    required this.runCode,
    required this.metricKey,
    required this.metricLabel,
    required this.value,
    required this.unit,
    this.baselineValue,
  });

  factory SimulationMetric({
    int? id,
    required int factoryId,
    required String runCode,
    required String metricKey,
    required String metricLabel,
    required double value,
    required String unit,
    double? baselineValue,
  }) = _SimulationMetricImpl;

  factory SimulationMetric.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimulationMetric(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      runCode: jsonSerialization['runCode'] as String,
      metricKey: jsonSerialization['metricKey'] as String,
      metricLabel: jsonSerialization['metricLabel'] as String,
      value: (jsonSerialization['value'] as num).toDouble(),
      unit: jsonSerialization['unit'] as String,
      baselineValue: (jsonSerialization['baselineValue'] as num?)?.toDouble(),
    );
  }

  static final t = SimulationMetricTable();

  static const db = SimulationMetricRepository._();

  @override
  int? id;

  int factoryId;

  String runCode;

  String metricKey;

  String metricLabel;

  double value;

  String unit;

  double? baselineValue;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SimulationMetric]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SimulationMetric copyWith({
    int? id,
    int? factoryId,
    String? runCode,
    String? metricKey,
    String? metricLabel,
    double? value,
    String? unit,
    double? baselineValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimulationMetric',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'runCode': runCode,
      'metricKey': metricKey,
      'metricLabel': metricLabel,
      'value': value,
      'unit': unit,
      if (baselineValue != null) 'baselineValue': baselineValue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimulationMetric',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'runCode': runCode,
      'metricKey': metricKey,
      'metricLabel': metricLabel,
      'value': value,
      'unit': unit,
      if (baselineValue != null) 'baselineValue': baselineValue,
    };
  }

  static SimulationMetricInclude include() {
    return SimulationMetricInclude._();
  }

  static SimulationMetricIncludeList includeList({
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    SimulationMetricInclude? include,
  }) {
    return SimulationMetricIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimulationMetricImpl extends SimulationMetric {
  _SimulationMetricImpl({
    int? id,
    required int factoryId,
    required String runCode,
    required String metricKey,
    required String metricLabel,
    required double value,
    required String unit,
    double? baselineValue,
  }) : super._(
         id: id,
         factoryId: factoryId,
         runCode: runCode,
         metricKey: metricKey,
         metricLabel: metricLabel,
         value: value,
         unit: unit,
         baselineValue: baselineValue,
       );

  /// Returns a shallow copy of this [SimulationMetric]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SimulationMetric copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? runCode,
    String? metricKey,
    String? metricLabel,
    double? value,
    String? unit,
    Object? baselineValue = _Undefined,
  }) {
    return SimulationMetric(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      runCode: runCode ?? this.runCode,
      metricKey: metricKey ?? this.metricKey,
      metricLabel: metricLabel ?? this.metricLabel,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      baselineValue: baselineValue is double?
          ? baselineValue
          : this.baselineValue,
    );
  }
}

class SimulationMetricUpdateTable
    extends _is.UpdateTable<SimulationMetricTable> {
  SimulationMetricUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> runCode(String value) => _is.ColumnValue(
    table.runCode,
    value,
  );

  _is.ColumnValue<String, String> metricKey(String value) => _is.ColumnValue(
    table.metricKey,
    value,
  );

  _is.ColumnValue<String, String> metricLabel(String value) => _is.ColumnValue(
    table.metricLabel,
    value,
  );

  _is.ColumnValue<double, double> value(double value) => _is.ColumnValue(
    table.value,
    value,
  );

  _is.ColumnValue<String, String> unit(String value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<double, double> baselineValue(double? value) =>
      _is.ColumnValue(
        table.baselineValue,
        value,
      );
}

class SimulationMetricTable extends _is.Table<int?> {
  SimulationMetricTable({super.tableRelation})
    : super(tableName: 'simulation_metric') {
    updateTable = SimulationMetricUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    runCode = _is.ColumnString(
      'runCode',
      this,
    );
    metricKey = _is.ColumnString(
      'metricKey',
      this,
    );
    metricLabel = _is.ColumnString(
      'metricLabel',
      this,
    );
    value = _is.ColumnDouble(
      'value',
      this,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
    baselineValue = _is.ColumnDouble(
      'baselineValue',
      this,
    );
  }

  late final SimulationMetricUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString runCode;

  late final _is.ColumnString metricKey;

  late final _is.ColumnString metricLabel;

  late final _is.ColumnDouble value;

  late final _is.ColumnString unit;

  late final _is.ColumnDouble baselineValue;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    runCode,
    metricKey,
    metricLabel,
    value,
    unit,
    baselineValue,
  ];
}

class SimulationMetricInclude extends _is.IncludeObject {
  SimulationMetricInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SimulationMetric.t;
}

class SimulationMetricIncludeList extends _is.IncludeList {
  SimulationMetricIncludeList._({
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SimulationMetric.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SimulationMetric.t;
}

class SimulationMetricRepository {
  const SimulationMetricRepository._();

  /// Returns a list of [SimulationMetric]s matching the given query parameters.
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
  Future<List<SimulationMetric>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SimulationMetric>(
      where: where?.call(SimulationMetric.t),
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SimulationMetric]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SimulationMetric.t`.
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
  _ida.Stream<List<SimulationMetric>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SimulationMetric>(
      where: where?.call(SimulationMetric.t),
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SimulationMetric] matching the given query parameters.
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
  Future<SimulationMetric?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    int? offset,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SimulationMetric>(
      where: where?.call(SimulationMetric.t),
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SimulationMetric] by its [id] or null if no such row exists.
  Future<SimulationMetric?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SimulationMetric>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SimulationMetric]s in the list and returns the inserted rows.
  ///
  /// The returned [SimulationMetric]s will have their `id` fields set.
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
  Future<List<SimulationMetric>> insert(
    _is.DatabaseSession session,
    List<SimulationMetric> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SimulationMetric>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SimulationMetric] and returns the inserted row.
  ///
  /// The returned [SimulationMetric] will have its `id` field set.
  Future<SimulationMetric> insertRow(
    _is.DatabaseSession session,
    SimulationMetric row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SimulationMetric>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SimulationMetric]s in the list and returns the resulting rows.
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
  /// The returned [SimulationMetric]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationMetric>> upsert(
    _is.DatabaseSession session,
    List<SimulationMetric> rows, {
    required _is.ColumnSelections<SimulationMetricTable> conflictColumns,
    _is.ColumnSelections<SimulationMetricTable>? updateColumns,
    _is.WhereExpressionBuilder<SimulationMetricTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SimulationMetric>(
      rows,
      conflictColumns: conflictColumns(SimulationMetric.t),
      updateColumns: updateColumns?.call(SimulationMetric.t),
      updateWhere: updateWhere?.call(SimulationMetric.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SimulationMetric] and returns the resulting row.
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
  /// The returned [SimulationMetric] will have its `id` field set.
  Future<SimulationMetric?> upsertRow(
    _is.DatabaseSession session,
    SimulationMetric row, {
    required _is.ColumnSelections<SimulationMetricTable> conflictColumns,
    _is.ColumnSelections<SimulationMetricTable>? updateColumns,
    _is.WhereExpressionBuilder<SimulationMetricTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SimulationMetric>(
      row,
      conflictColumns: conflictColumns(SimulationMetric.t),
      updateColumns: updateColumns?.call(SimulationMetric.t),
      updateWhere: updateWhere?.call(SimulationMetric.t),
      transaction: transaction,
    );
  }

  /// Updates all [SimulationMetric]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationMetric>> update(
    _is.DatabaseSession session,
    List<SimulationMetric> rows, {
    _is.ColumnSelections<SimulationMetricTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SimulationMetric>(
      rows,
      columns: columns?.call(SimulationMetric.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SimulationMetric]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SimulationMetric> updateRow(
    _is.DatabaseSession session,
    SimulationMetric row, {
    _is.ColumnSelections<SimulationMetricTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SimulationMetric>(
      row,
      columns: columns?.call(SimulationMetric.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SimulationMetric] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SimulationMetric?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SimulationMetricUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SimulationMetric>(
      id,
      columnValues: columnValues(SimulationMetric.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SimulationMetric]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SimulationMetric>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SimulationMetricUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SimulationMetricTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SimulationMetric>(
      columnValues: columnValues(SimulationMetric.t.updateTable),
      where: where(SimulationMetric.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SimulationMetric]s in the list and returns the deleted rows.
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
  Future<List<SimulationMetric>> delete(
    _is.DatabaseSession session,
    List<SimulationMetric> rows, {
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SimulationMetric>(
      rows,
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SimulationMetric].
  Future<SimulationMetric> deleteRow(
    _is.DatabaseSession session,
    SimulationMetric row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SimulationMetric>(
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
  Future<List<SimulationMetric>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimulationMetricTable> where,
    _is.OrderByBuilder<SimulationMetricTable>? orderBy,
    _is.OrderByListBuilder<SimulationMetricTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SimulationMetric>(
      where: where(SimulationMetric.t),
      orderBy: orderBy?.call(SimulationMetric.t),
      orderByList: orderByList?.call(SimulationMetric.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SimulationMetricTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SimulationMetric>(
      where: where?.call(SimulationMetric.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SimulationMetric] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SimulationMetricTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SimulationMetric>(
      where: where(SimulationMetric.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
