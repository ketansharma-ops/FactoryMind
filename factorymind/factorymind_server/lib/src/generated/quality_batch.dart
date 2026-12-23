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

abstract class QualityBatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QualityBatch._({
    this.id,
    required this.factoryId,
    required this.batchCode,
    required this.orderCode,
    required this.machineCode,
    required this.unitCount,
    required this.riskScore,
    required this.status,
    this.flaggedReason,
    this.inspectionNote,
    this.inspectedBy,
    this.inspectedAt,
    required this.updatedAt,
  });

  factory QualityBatch({
    int? id,
    required int factoryId,
    required String batchCode,
    required String orderCode,
    required String machineCode,
    required int unitCount,
    required double riskScore,
    required String status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt,
    required DateTime updatedAt,
  }) = _QualityBatchImpl;

  factory QualityBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return QualityBatch(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      batchCode: jsonSerialization['batchCode'] as String,
      orderCode: jsonSerialization['orderCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      unitCount: jsonSerialization['unitCount'] as int,
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      flaggedReason: jsonSerialization['flaggedReason'] as String?,
      inspectionNote: jsonSerialization['inspectionNote'] as String?,
      inspectedBy: jsonSerialization['inspectedBy'] as String?,
      inspectedAt: jsonSerialization['inspectedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['inspectedAt'],
            ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = QualityBatchTable();

  static const db = QualityBatchRepository._();

  @override
  int? id;

  int factoryId;

  String batchCode;

  String orderCode;

  String machineCode;

  int unitCount;

  double riskScore;

  String status;

  String? flaggedReason;

  String? inspectionNote;

  String? inspectedBy;

  DateTime? inspectedAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QualityBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QualityBatch copyWith({
    int? id,
    int? factoryId,
    String? batchCode,
    String? orderCode,
    String? machineCode,
    int? unitCount,
    double? riskScore,
    String? status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QualityBatch',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'batchCode': batchCode,
      'orderCode': orderCode,
      'machineCode': machineCode,
      'unitCount': unitCount,
      'riskScore': riskScore,
      'status': status,
      if (flaggedReason != null) 'flaggedReason': flaggedReason,
      if (inspectionNote != null) 'inspectionNote': inspectionNote,
      if (inspectedBy != null) 'inspectedBy': inspectedBy,
      if (inspectedAt != null) 'inspectedAt': inspectedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QualityBatch',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'batchCode': batchCode,
      'orderCode': orderCode,
      'machineCode': machineCode,
      'unitCount': unitCount,
      'riskScore': riskScore,
      'status': status,
      if (flaggedReason != null) 'flaggedReason': flaggedReason,
      if (inspectionNote != null) 'inspectionNote': inspectionNote,
      if (inspectedBy != null) 'inspectedBy': inspectedBy,
      if (inspectedAt != null) 'inspectedAt': inspectedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QualityBatchInclude include() {
    return QualityBatchInclude._();
  }

  static QualityBatchIncludeList includeList({
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    QualityBatchInclude? include,
  }) {
    return QualityBatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QualityBatchImpl extends QualityBatch {
  _QualityBatchImpl({
    int? id,
    required int factoryId,
    required String batchCode,
    required String orderCode,
    required String machineCode,
    required int unitCount,
    required double riskScore,
    required String status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         batchCode: batchCode,
         orderCode: orderCode,
         machineCode: machineCode,
         unitCount: unitCount,
         riskScore: riskScore,
         status: status,
         flaggedReason: flaggedReason,
         inspectionNote: inspectionNote,
         inspectedBy: inspectedBy,
         inspectedAt: inspectedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QualityBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QualityBatch copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? batchCode,
    String? orderCode,
    String? machineCode,
    int? unitCount,
    double? riskScore,
    String? status,
    Object? flaggedReason = _Undefined,
    Object? inspectionNote = _Undefined,
    Object? inspectedBy = _Undefined,
    DateTime? inspectedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return QualityBatch(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      batchCode: batchCode ?? this.batchCode,
      orderCode: orderCode ?? this.orderCode,
      machineCode: machineCode ?? this.machineCode,
      unitCount: unitCount ?? this.unitCount,
      riskScore: riskScore ?? this.riskScore,
      status: status ?? this.status,
      flaggedReason: flaggedReason is String?
          ? flaggedReason
          : this.flaggedReason,
      inspectionNote: inspectionNote is String?
          ? inspectionNote
          : this.inspectionNote,
      inspectedBy: inspectedBy is String? ? inspectedBy : this.inspectedBy,
      inspectedAt: inspectedAt is _is.UndefinedSentinel
          ? this.inspectedAt
          : inspectedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QualityBatchUpdateTable extends _is.UpdateTable<QualityBatchTable> {
  QualityBatchUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> batchCode(String value) => _is.ColumnValue(
    table.batchCode,
    value,
  );

  _is.ColumnValue<String, String> orderCode(String value) => _is.ColumnValue(
    table.orderCode,
    value,
  );

  _is.ColumnValue<String, String> machineCode(String value) => _is.ColumnValue(
    table.machineCode,
    value,
  );

  _is.ColumnValue<int, int> unitCount(int value) => _is.ColumnValue(
    table.unitCount,
    value,
  );

  _is.ColumnValue<double, double> riskScore(double value) => _is.ColumnValue(
    table.riskScore,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> flaggedReason(String? value) =>
      _is.ColumnValue(
        table.flaggedReason,
        value,
      );

  _is.ColumnValue<String, String> inspectionNote(String? value) =>
      _is.ColumnValue(
        table.inspectionNote,
        value,
      );

  _is.ColumnValue<String, String> inspectedBy(String? value) => _is.ColumnValue(
    table.inspectedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> inspectedAt(DateTime? value) =>
      _is.ColumnValue(
        table.inspectedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class QualityBatchTable extends _is.Table<int?> {
  QualityBatchTable({super.tableRelation}) : super(tableName: 'quality_batch') {
    updateTable = QualityBatchUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    batchCode = _is.ColumnString(
      'batchCode',
      this,
    );
    orderCode = _is.ColumnString(
      'orderCode',
      this,
    );
    machineCode = _is.ColumnString(
      'machineCode',
      this,
    );
    unitCount = _is.ColumnInt(
      'unitCount',
      this,
    );
    riskScore = _is.ColumnDouble(
      'riskScore',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    flaggedReason = _is.ColumnString(
      'flaggedReason',
      this,
    );
    inspectionNote = _is.ColumnString(
      'inspectionNote',
      this,
    );
    inspectedBy = _is.ColumnString(
      'inspectedBy',
      this,
    );
    inspectedAt = _is.ColumnDateTime(
      'inspectedAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final QualityBatchUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString batchCode;

  late final _is.ColumnString orderCode;

  late final _is.ColumnString machineCode;

  late final _is.ColumnInt unitCount;

  late final _is.ColumnDouble riskScore;

  late final _is.ColumnString status;

  late final _is.ColumnString flaggedReason;

  late final _is.ColumnString inspectionNote;

  late final _is.ColumnString inspectedBy;

  late final _is.ColumnDateTime inspectedAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    batchCode,
    orderCode,
    machineCode,
    unitCount,
    riskScore,
    status,
    flaggedReason,
    inspectionNote,
    inspectedBy,
    inspectedAt,
    updatedAt,
  ];
}

class QualityBatchInclude extends _is.IncludeObject {
  QualityBatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QualityBatch.t;
}

class QualityBatchIncludeList extends _is.IncludeList {
  QualityBatchIncludeList._({
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QualityBatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QualityBatch.t;
}

class QualityBatchRepository {
  const QualityBatchRepository._();

  /// Returns a list of [QualityBatch]s matching the given query parameters.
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
  Future<List<QualityBatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QualityBatch>(
      where: where?.call(QualityBatch.t),
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QualityBatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QualityBatch.t`.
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
  _ida.Stream<List<QualityBatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QualityBatch>(
      where: where?.call(QualityBatch.t),
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QualityBatch] matching the given query parameters.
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
  Future<QualityBatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    int? offset,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QualityBatch>(
      where: where?.call(QualityBatch.t),
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QualityBatch] by its [id] or null if no such row exists.
  Future<QualityBatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QualityBatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QualityBatch]s in the list and returns the inserted rows.
  ///
  /// The returned [QualityBatch]s will have their `id` fields set.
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
  Future<List<QualityBatch>> insert(
    _is.DatabaseSession session,
    List<QualityBatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QualityBatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QualityBatch] and returns the inserted row.
  ///
  /// The returned [QualityBatch] will have its `id` field set.
  Future<QualityBatch> insertRow(
    _is.DatabaseSession session,
    QualityBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QualityBatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QualityBatch]s in the list and returns the resulting rows.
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
  /// The returned [QualityBatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QualityBatch>> upsert(
    _is.DatabaseSession session,
    List<QualityBatch> rows, {
    required _is.ColumnSelections<QualityBatchTable> conflictColumns,
    _is.ColumnSelections<QualityBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<QualityBatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QualityBatch>(
      rows,
      conflictColumns: conflictColumns(QualityBatch.t),
      updateColumns: updateColumns?.call(QualityBatch.t),
      updateWhere: updateWhere?.call(QualityBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QualityBatch] and returns the resulting row.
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
  /// The returned [QualityBatch] will have its `id` field set.
  Future<QualityBatch?> upsertRow(
    _is.DatabaseSession session,
    QualityBatch row, {
    required _is.ColumnSelections<QualityBatchTable> conflictColumns,
    _is.ColumnSelections<QualityBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<QualityBatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QualityBatch>(
      row,
      conflictColumns: conflictColumns(QualityBatch.t),
      updateColumns: updateColumns?.call(QualityBatch.t),
      updateWhere: updateWhere?.call(QualityBatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [QualityBatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QualityBatch>> update(
    _is.DatabaseSession session,
    List<QualityBatch> rows, {
    _is.ColumnSelections<QualityBatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QualityBatch>(
      rows,
      columns: columns?.call(QualityBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QualityBatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QualityBatch> updateRow(
    _is.DatabaseSession session,
    QualityBatch row, {
    _is.ColumnSelections<QualityBatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QualityBatch>(
      row,
      columns: columns?.call(QualityBatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QualityBatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QualityBatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QualityBatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QualityBatch>(
      id,
      columnValues: columnValues(QualityBatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QualityBatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QualityBatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QualityBatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QualityBatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QualityBatch>(
      columnValues: columnValues(QualityBatch.t.updateTable),
      where: where(QualityBatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QualityBatch]s in the list and returns the deleted rows.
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
  Future<List<QualityBatch>> delete(
    _is.DatabaseSession session,
    List<QualityBatch> rows, {
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QualityBatch>(
      rows,
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QualityBatch].
  Future<QualityBatch> deleteRow(
    _is.DatabaseSession session,
    QualityBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QualityBatch>(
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
  Future<List<QualityBatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QualityBatchTable> where,
    _is.OrderByBuilder<QualityBatchTable>? orderBy,
    _is.OrderByListBuilder<QualityBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QualityBatch>(
      where: where(QualityBatch.t),
      orderBy: orderBy?.call(QualityBatch.t),
      orderByList: orderByList?.call(QualityBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QualityBatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QualityBatch>(
      where: where?.call(QualityBatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QualityBatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QualityBatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QualityBatch>(
      where: where(QualityBatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
