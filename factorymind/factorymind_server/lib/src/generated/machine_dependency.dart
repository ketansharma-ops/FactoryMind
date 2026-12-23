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

abstract class MachineDependency
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MachineDependency._({
    this.id,
    required this.factoryId,
    required this.fromMachineCode,
    required this.toMachineCode,
    required this.dependencyType,
    required this.speedFactor,
    required this.isActive,
  });

  factory MachineDependency({
    int? id,
    required int factoryId,
    required String fromMachineCode,
    required String toMachineCode,
    required String dependencyType,
    required double speedFactor,
    required bool isActive,
  }) = _MachineDependencyImpl;

  factory MachineDependency.fromJson(Map<String, dynamic> jsonSerialization) {
    return MachineDependency(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      fromMachineCode: jsonSerialization['fromMachineCode'] as String,
      toMachineCode: jsonSerialization['toMachineCode'] as String,
      dependencyType: jsonSerialization['dependencyType'] as String,
      speedFactor: (jsonSerialization['speedFactor'] as num).toDouble(),
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = MachineDependencyTable();

  static const db = MachineDependencyRepository._();

  @override
  int? id;

  int factoryId;

  String fromMachineCode;

  String toMachineCode;

  String dependencyType;

  double speedFactor;

  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MachineDependency]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MachineDependency copyWith({
    int? id,
    int? factoryId,
    String? fromMachineCode,
    String? toMachineCode,
    String? dependencyType,
    double? speedFactor,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MachineDependency',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'fromMachineCode': fromMachineCode,
      'toMachineCode': toMachineCode,
      'dependencyType': dependencyType,
      'speedFactor': speedFactor,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MachineDependency',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'fromMachineCode': fromMachineCode,
      'toMachineCode': toMachineCode,
      'dependencyType': dependencyType,
      'speedFactor': speedFactor,
      'isActive': isActive,
    };
  }

  static MachineDependencyInclude include() {
    return MachineDependencyInclude._();
  }

  static MachineDependencyIncludeList includeList({
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    MachineDependencyInclude? include,
  }) {
    return MachineDependencyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MachineDependencyImpl extends MachineDependency {
  _MachineDependencyImpl({
    int? id,
    required int factoryId,
    required String fromMachineCode,
    required String toMachineCode,
    required String dependencyType,
    required double speedFactor,
    required bool isActive,
  }) : super._(
         id: id,
         factoryId: factoryId,
         fromMachineCode: fromMachineCode,
         toMachineCode: toMachineCode,
         dependencyType: dependencyType,
         speedFactor: speedFactor,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [MachineDependency]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MachineDependency copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? fromMachineCode,
    String? toMachineCode,
    String? dependencyType,
    double? speedFactor,
    bool? isActive,
  }) {
    return MachineDependency(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      fromMachineCode: fromMachineCode ?? this.fromMachineCode,
      toMachineCode: toMachineCode ?? this.toMachineCode,
      dependencyType: dependencyType ?? this.dependencyType,
      speedFactor: speedFactor ?? this.speedFactor,
      isActive: isActive ?? this.isActive,
    );
  }
}

class MachineDependencyUpdateTable
    extends _is.UpdateTable<MachineDependencyTable> {
  MachineDependencyUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> fromMachineCode(String value) =>
      _is.ColumnValue(
        table.fromMachineCode,
        value,
      );

  _is.ColumnValue<String, String> toMachineCode(String value) =>
      _is.ColumnValue(
        table.toMachineCode,
        value,
      );

  _is.ColumnValue<String, String> dependencyType(String value) =>
      _is.ColumnValue(
        table.dependencyType,
        value,
      );

  _is.ColumnValue<double, double> speedFactor(double value) => _is.ColumnValue(
    table.speedFactor,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class MachineDependencyTable extends _is.Table<int?> {
  MachineDependencyTable({super.tableRelation})
    : super(tableName: 'machine_dependency') {
    updateTable = MachineDependencyUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    fromMachineCode = _is.ColumnString(
      'fromMachineCode',
      this,
    );
    toMachineCode = _is.ColumnString(
      'toMachineCode',
      this,
    );
    dependencyType = _is.ColumnString(
      'dependencyType',
      this,
    );
    speedFactor = _is.ColumnDouble(
      'speedFactor',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
  }

  late final MachineDependencyUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString fromMachineCode;

  late final _is.ColumnString toMachineCode;

  late final _is.ColumnString dependencyType;

  late final _is.ColumnDouble speedFactor;

  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    fromMachineCode,
    toMachineCode,
    dependencyType,
    speedFactor,
    isActive,
  ];
}

class MachineDependencyInclude extends _is.IncludeObject {
  MachineDependencyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MachineDependency.t;
}

class MachineDependencyIncludeList extends _is.IncludeList {
  MachineDependencyIncludeList._({
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MachineDependency.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MachineDependency.t;
}

class MachineDependencyRepository {
  const MachineDependencyRepository._();

  /// Returns a list of [MachineDependency]s matching the given query parameters.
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
  Future<List<MachineDependency>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MachineDependency>(
      where: where?.call(MachineDependency.t),
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MachineDependency]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MachineDependency.t`.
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
  _ida.Stream<List<MachineDependency>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MachineDependency>(
      where: where?.call(MachineDependency.t),
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MachineDependency] matching the given query parameters.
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
  Future<MachineDependency?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    int? offset,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MachineDependency>(
      where: where?.call(MachineDependency.t),
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MachineDependency] by its [id] or null if no such row exists.
  Future<MachineDependency?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MachineDependency>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MachineDependency]s in the list and returns the inserted rows.
  ///
  /// The returned [MachineDependency]s will have their `id` fields set.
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
  Future<List<MachineDependency>> insert(
    _is.DatabaseSession session,
    List<MachineDependency> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MachineDependency>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MachineDependency] and returns the inserted row.
  ///
  /// The returned [MachineDependency] will have its `id` field set.
  Future<MachineDependency> insertRow(
    _is.DatabaseSession session,
    MachineDependency row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MachineDependency>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MachineDependency]s in the list and returns the resulting rows.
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
  /// The returned [MachineDependency]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MachineDependency>> upsert(
    _is.DatabaseSession session,
    List<MachineDependency> rows, {
    required _is.ColumnSelections<MachineDependencyTable> conflictColumns,
    _is.ColumnSelections<MachineDependencyTable>? updateColumns,
    _is.WhereExpressionBuilder<MachineDependencyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MachineDependency>(
      rows,
      conflictColumns: conflictColumns(MachineDependency.t),
      updateColumns: updateColumns?.call(MachineDependency.t),
      updateWhere: updateWhere?.call(MachineDependency.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MachineDependency] and returns the resulting row.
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
  /// The returned [MachineDependency] will have its `id` field set.
  Future<MachineDependency?> upsertRow(
    _is.DatabaseSession session,
    MachineDependency row, {
    required _is.ColumnSelections<MachineDependencyTable> conflictColumns,
    _is.ColumnSelections<MachineDependencyTable>? updateColumns,
    _is.WhereExpressionBuilder<MachineDependencyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MachineDependency>(
      row,
      conflictColumns: conflictColumns(MachineDependency.t),
      updateColumns: updateColumns?.call(MachineDependency.t),
      updateWhere: updateWhere?.call(MachineDependency.t),
      transaction: transaction,
    );
  }

  /// Updates all [MachineDependency]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MachineDependency>> update(
    _is.DatabaseSession session,
    List<MachineDependency> rows, {
    _is.ColumnSelections<MachineDependencyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MachineDependency>(
      rows,
      columns: columns?.call(MachineDependency.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MachineDependency]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MachineDependency> updateRow(
    _is.DatabaseSession session,
    MachineDependency row, {
    _is.ColumnSelections<MachineDependencyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MachineDependency>(
      row,
      columns: columns?.call(MachineDependency.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MachineDependency] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MachineDependency?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MachineDependencyUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MachineDependency>(
      id,
      columnValues: columnValues(MachineDependency.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MachineDependency]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MachineDependency>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MachineDependencyUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MachineDependencyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MachineDependency>(
      columnValues: columnValues(MachineDependency.t.updateTable),
      where: where(MachineDependency.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MachineDependency]s in the list and returns the deleted rows.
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
  Future<List<MachineDependency>> delete(
    _is.DatabaseSession session,
    List<MachineDependency> rows, {
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MachineDependency>(
      rows,
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MachineDependency].
  Future<MachineDependency> deleteRow(
    _is.DatabaseSession session,
    MachineDependency row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MachineDependency>(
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
  Future<List<MachineDependency>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MachineDependencyTable> where,
    _is.OrderByBuilder<MachineDependencyTable>? orderBy,
    _is.OrderByListBuilder<MachineDependencyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MachineDependency>(
      where: where(MachineDependency.t),
      orderBy: orderBy?.call(MachineDependency.t),
      orderByList: orderByList?.call(MachineDependency.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineDependencyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MachineDependency>(
      where: where?.call(MachineDependency.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MachineDependency] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MachineDependencyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MachineDependency>(
      where: where(MachineDependency.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
