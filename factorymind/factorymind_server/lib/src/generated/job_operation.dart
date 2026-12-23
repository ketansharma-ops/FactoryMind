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

abstract class JobOperation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  JobOperation._({
    this.id,
    required this.factoryId,
    required this.orderCode,
    required this.sequenceIndex,
    required this.operationName,
    required this.requiredType,
    required this.assignedMachineCode,
    this.backupMachineCode,
    required this.durationMinutes,
    required this.remainingMinutes,
    required this.status,
    required this.batchCode,
  });

  factory JobOperation({
    int? id,
    required int factoryId,
    required String orderCode,
    required int sequenceIndex,
    required String operationName,
    required String requiredType,
    required String assignedMachineCode,
    String? backupMachineCode,
    required double durationMinutes,
    required double remainingMinutes,
    required String status,
    required String batchCode,
  }) = _JobOperationImpl;

  factory JobOperation.fromJson(Map<String, dynamic> jsonSerialization) {
    return JobOperation(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      orderCode: jsonSerialization['orderCode'] as String,
      sequenceIndex: jsonSerialization['sequenceIndex'] as int,
      operationName: jsonSerialization['operationName'] as String,
      requiredType: jsonSerialization['requiredType'] as String,
      assignedMachineCode: jsonSerialization['assignedMachineCode'] as String,
      backupMachineCode: jsonSerialization['backupMachineCode'] as String?,
      durationMinutes: (jsonSerialization['durationMinutes'] as num).toDouble(),
      remainingMinutes: (jsonSerialization['remainingMinutes'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
      batchCode: jsonSerialization['batchCode'] as String,
    );
  }

  static final t = JobOperationTable();

  static const db = JobOperationRepository._();

  @override
  int? id;

  int factoryId;

  String orderCode;

  int sequenceIndex;

  String operationName;

  String requiredType;

  String assignedMachineCode;

  String? backupMachineCode;

  double durationMinutes;

  double remainingMinutes;

  String status;

  String batchCode;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [JobOperation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  JobOperation copyWith({
    int? id,
    int? factoryId,
    String? orderCode,
    int? sequenceIndex,
    String? operationName,
    String? requiredType,
    String? assignedMachineCode,
    String? backupMachineCode,
    double? durationMinutes,
    double? remainingMinutes,
    String? status,
    String? batchCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobOperation',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'sequenceIndex': sequenceIndex,
      'operationName': operationName,
      'requiredType': requiredType,
      'assignedMachineCode': assignedMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      'durationMinutes': durationMinutes,
      'remainingMinutes': remainingMinutes,
      'status': status,
      'batchCode': batchCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobOperation',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'sequenceIndex': sequenceIndex,
      'operationName': operationName,
      'requiredType': requiredType,
      'assignedMachineCode': assignedMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      'durationMinutes': durationMinutes,
      'remainingMinutes': remainingMinutes,
      'status': status,
      'batchCode': batchCode,
    };
  }

  static JobOperationInclude include() {
    return JobOperationInclude._();
  }

  static JobOperationIncludeList includeList({
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    JobOperationInclude? include,
  }) {
    return JobOperationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobOperationImpl extends JobOperation {
  _JobOperationImpl({
    int? id,
    required int factoryId,
    required String orderCode,
    required int sequenceIndex,
    required String operationName,
    required String requiredType,
    required String assignedMachineCode,
    String? backupMachineCode,
    required double durationMinutes,
    required double remainingMinutes,
    required String status,
    required String batchCode,
  }) : super._(
         id: id,
         factoryId: factoryId,
         orderCode: orderCode,
         sequenceIndex: sequenceIndex,
         operationName: operationName,
         requiredType: requiredType,
         assignedMachineCode: assignedMachineCode,
         backupMachineCode: backupMachineCode,
         durationMinutes: durationMinutes,
         remainingMinutes: remainingMinutes,
         status: status,
         batchCode: batchCode,
       );

  /// Returns a shallow copy of this [JobOperation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  JobOperation copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? orderCode,
    int? sequenceIndex,
    String? operationName,
    String? requiredType,
    String? assignedMachineCode,
    Object? backupMachineCode = _Undefined,
    double? durationMinutes,
    double? remainingMinutes,
    String? status,
    String? batchCode,
  }) {
    return JobOperation(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      orderCode: orderCode ?? this.orderCode,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      operationName: operationName ?? this.operationName,
      requiredType: requiredType ?? this.requiredType,
      assignedMachineCode: assignedMachineCode ?? this.assignedMachineCode,
      backupMachineCode: backupMachineCode is String?
          ? backupMachineCode
          : this.backupMachineCode,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      remainingMinutes: remainingMinutes ?? this.remainingMinutes,
      status: status ?? this.status,
      batchCode: batchCode ?? this.batchCode,
    );
  }
}

class JobOperationUpdateTable extends _is.UpdateTable<JobOperationTable> {
  JobOperationUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> orderCode(String value) => _is.ColumnValue(
    table.orderCode,
    value,
  );

  _is.ColumnValue<int, int> sequenceIndex(int value) => _is.ColumnValue(
    table.sequenceIndex,
    value,
  );

  _is.ColumnValue<String, String> operationName(String value) =>
      _is.ColumnValue(
        table.operationName,
        value,
      );

  _is.ColumnValue<String, String> requiredType(String value) => _is.ColumnValue(
    table.requiredType,
    value,
  );

  _is.ColumnValue<String, String> assignedMachineCode(String value) =>
      _is.ColumnValue(
        table.assignedMachineCode,
        value,
      );

  _is.ColumnValue<String, String> backupMachineCode(String? value) =>
      _is.ColumnValue(
        table.backupMachineCode,
        value,
      );

  _is.ColumnValue<double, double> durationMinutes(double value) =>
      _is.ColumnValue(
        table.durationMinutes,
        value,
      );

  _is.ColumnValue<double, double> remainingMinutes(double value) =>
      _is.ColumnValue(
        table.remainingMinutes,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> batchCode(String value) => _is.ColumnValue(
    table.batchCode,
    value,
  );
}

class JobOperationTable extends _is.Table<int?> {
  JobOperationTable({super.tableRelation}) : super(tableName: 'job_operation') {
    updateTable = JobOperationUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    orderCode = _is.ColumnString(
      'orderCode',
      this,
    );
    sequenceIndex = _is.ColumnInt(
      'sequenceIndex',
      this,
    );
    operationName = _is.ColumnString(
      'operationName',
      this,
    );
    requiredType = _is.ColumnString(
      'requiredType',
      this,
    );
    assignedMachineCode = _is.ColumnString(
      'assignedMachineCode',
      this,
    );
    backupMachineCode = _is.ColumnString(
      'backupMachineCode',
      this,
    );
    durationMinutes = _is.ColumnDouble(
      'durationMinutes',
      this,
    );
    remainingMinutes = _is.ColumnDouble(
      'remainingMinutes',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    batchCode = _is.ColumnString(
      'batchCode',
      this,
    );
  }

  late final JobOperationUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString orderCode;

  late final _is.ColumnInt sequenceIndex;

  late final _is.ColumnString operationName;

  late final _is.ColumnString requiredType;

  late final _is.ColumnString assignedMachineCode;

  late final _is.ColumnString backupMachineCode;

  late final _is.ColumnDouble durationMinutes;

  late final _is.ColumnDouble remainingMinutes;

  late final _is.ColumnString status;

  late final _is.ColumnString batchCode;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    orderCode,
    sequenceIndex,
    operationName,
    requiredType,
    assignedMachineCode,
    backupMachineCode,
    durationMinutes,
    remainingMinutes,
    status,
    batchCode,
  ];
}

class JobOperationInclude extends _is.IncludeObject {
  JobOperationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => JobOperation.t;
}

class JobOperationIncludeList extends _is.IncludeList {
  JobOperationIncludeList._({
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(JobOperation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => JobOperation.t;
}

class JobOperationRepository {
  const JobOperationRepository._();

  /// Returns a list of [JobOperation]s matching the given query parameters.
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
  Future<List<JobOperation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<JobOperation>(
      where: where?.call(JobOperation.t),
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [JobOperation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `JobOperation.t`.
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
  _ida.Stream<List<JobOperation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<JobOperation>(
      where: where?.call(JobOperation.t),
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [JobOperation] matching the given query parameters.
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
  Future<JobOperation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    int? offset,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<JobOperation>(
      where: where?.call(JobOperation.t),
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [JobOperation] by its [id] or null if no such row exists.
  Future<JobOperation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<JobOperation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [JobOperation]s in the list and returns the inserted rows.
  ///
  /// The returned [JobOperation]s will have their `id` fields set.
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
  Future<List<JobOperation>> insert(
    _is.DatabaseSession session,
    List<JobOperation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<JobOperation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [JobOperation] and returns the inserted row.
  ///
  /// The returned [JobOperation] will have its `id` field set.
  Future<JobOperation> insertRow(
    _is.DatabaseSession session,
    JobOperation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<JobOperation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [JobOperation]s in the list and returns the resulting rows.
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
  /// The returned [JobOperation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobOperation>> upsert(
    _is.DatabaseSession session,
    List<JobOperation> rows, {
    required _is.ColumnSelections<JobOperationTable> conflictColumns,
    _is.ColumnSelections<JobOperationTable>? updateColumns,
    _is.WhereExpressionBuilder<JobOperationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<JobOperation>(
      rows,
      conflictColumns: conflictColumns(JobOperation.t),
      updateColumns: updateColumns?.call(JobOperation.t),
      updateWhere: updateWhere?.call(JobOperation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [JobOperation] and returns the resulting row.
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
  /// The returned [JobOperation] will have its `id` field set.
  Future<JobOperation?> upsertRow(
    _is.DatabaseSession session,
    JobOperation row, {
    required _is.ColumnSelections<JobOperationTable> conflictColumns,
    _is.ColumnSelections<JobOperationTable>? updateColumns,
    _is.WhereExpressionBuilder<JobOperationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<JobOperation>(
      row,
      conflictColumns: conflictColumns(JobOperation.t),
      updateColumns: updateColumns?.call(JobOperation.t),
      updateWhere: updateWhere?.call(JobOperation.t),
      transaction: transaction,
    );
  }

  /// Updates all [JobOperation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobOperation>> update(
    _is.DatabaseSession session,
    List<JobOperation> rows, {
    _is.ColumnSelections<JobOperationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<JobOperation>(
      rows,
      columns: columns?.call(JobOperation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [JobOperation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<JobOperation> updateRow(
    _is.DatabaseSession session,
    JobOperation row, {
    _is.ColumnSelections<JobOperationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<JobOperation>(
      row,
      columns: columns?.call(JobOperation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JobOperation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<JobOperation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<JobOperationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<JobOperation>(
      id,
      columnValues: columnValues(JobOperation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [JobOperation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobOperation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JobOperationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JobOperationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<JobOperation>(
      columnValues: columnValues(JobOperation.t.updateTable),
      where: where(JobOperation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [JobOperation]s in the list and returns the deleted rows.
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
  Future<List<JobOperation>> delete(
    _is.DatabaseSession session,
    List<JobOperation> rows, {
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<JobOperation>(
      rows,
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [JobOperation].
  Future<JobOperation> deleteRow(
    _is.DatabaseSession session,
    JobOperation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<JobOperation>(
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
  Future<List<JobOperation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobOperationTable> where,
    _is.OrderByBuilder<JobOperationTable>? orderBy,
    _is.OrderByListBuilder<JobOperationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<JobOperation>(
      where: where(JobOperation.t),
      orderBy: orderBy?.call(JobOperation.t),
      orderByList: orderByList?.call(JobOperation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobOperationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<JobOperation>(
      where: where?.call(JobOperation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [JobOperation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobOperationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<JobOperation>(
      where: where(JobOperation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
