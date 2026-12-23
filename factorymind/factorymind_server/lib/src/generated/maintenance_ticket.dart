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

abstract class MaintenanceTicket
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MaintenanceTicket._({
    this.id,
    required this.factoryId,
    required this.ticketCode,
    required this.machineCode,
    this.incidentCode,
    required this.issueSummary,
    required this.rootCause,
    this.requiredPartSku,
    required this.requiredPartQty,
    required this.estimatedMinutes,
    required this.estimatedCost,
    required this.status,
    required this.createdAt,
    this.completedAt,
  });

  factory MaintenanceTicket({
    int? id,
    required int factoryId,
    required String ticketCode,
    required String machineCode,
    String? incidentCode,
    required String issueSummary,
    required String rootCause,
    String? requiredPartSku,
    required int requiredPartQty,
    required double estimatedMinutes,
    required double estimatedCost,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) = _MaintenanceTicketImpl;

  factory MaintenanceTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaintenanceTicket(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      ticketCode: jsonSerialization['ticketCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      incidentCode: jsonSerialization['incidentCode'] as String?,
      issueSummary: jsonSerialization['issueSummary'] as String,
      rootCause: jsonSerialization['rootCause'] as String,
      requiredPartSku: jsonSerialization['requiredPartSku'] as String?,
      requiredPartQty: jsonSerialization['requiredPartQty'] as int,
      estimatedMinutes: (jsonSerialization['estimatedMinutes'] as num)
          .toDouble(),
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = MaintenanceTicketTable();

  static const db = MaintenanceTicketRepository._();

  @override
  int? id;

  int factoryId;

  String ticketCode;

  String machineCode;

  String? incidentCode;

  String issueSummary;

  String rootCause;

  String? requiredPartSku;

  int requiredPartQty;

  double estimatedMinutes;

  double estimatedCost;

  String status;

  DateTime createdAt;

  DateTime? completedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaintenanceTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MaintenanceTicket copyWith({
    int? id,
    int? factoryId,
    String? ticketCode,
    String? machineCode,
    String? incidentCode,
    String? issueSummary,
    String? rootCause,
    String? requiredPartSku,
    int? requiredPartQty,
    double? estimatedMinutes,
    double? estimatedCost,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaintenanceTicket',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'ticketCode': ticketCode,
      'machineCode': machineCode,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'issueSummary': issueSummary,
      'rootCause': rootCause,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'estimatedMinutes': estimatedMinutes,
      'estimatedCost': estimatedCost,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaintenanceTicket',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'ticketCode': ticketCode,
      'machineCode': machineCode,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'issueSummary': issueSummary,
      'rootCause': rootCause,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'estimatedMinutes': estimatedMinutes,
      'estimatedCost': estimatedCost,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  static MaintenanceTicketInclude include() {
    return MaintenanceTicketInclude._();
  }

  static MaintenanceTicketIncludeList includeList({
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    MaintenanceTicketInclude? include,
  }) {
    return MaintenanceTicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaintenanceTicketImpl extends MaintenanceTicket {
  _MaintenanceTicketImpl({
    int? id,
    required int factoryId,
    required String ticketCode,
    required String machineCode,
    String? incidentCode,
    required String issueSummary,
    required String rootCause,
    String? requiredPartSku,
    required int requiredPartQty,
    required double estimatedMinutes,
    required double estimatedCost,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         ticketCode: ticketCode,
         machineCode: machineCode,
         incidentCode: incidentCode,
         issueSummary: issueSummary,
         rootCause: rootCause,
         requiredPartSku: requiredPartSku,
         requiredPartQty: requiredPartQty,
         estimatedMinutes: estimatedMinutes,
         estimatedCost: estimatedCost,
         status: status,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [MaintenanceTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MaintenanceTicket copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? ticketCode,
    String? machineCode,
    Object? incidentCode = _Undefined,
    String? issueSummary,
    String? rootCause,
    Object? requiredPartSku = _Undefined,
    int? requiredPartQty,
    double? estimatedMinutes,
    double? estimatedCost,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  }) {
    return MaintenanceTicket(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      ticketCode: ticketCode ?? this.ticketCode,
      machineCode: machineCode ?? this.machineCode,
      incidentCode: incidentCode is String? ? incidentCode : this.incidentCode,
      issueSummary: issueSummary ?? this.issueSummary,
      rootCause: rootCause ?? this.rootCause,
      requiredPartSku: requiredPartSku is String?
          ? requiredPartSku
          : this.requiredPartSku,
      requiredPartQty: requiredPartQty ?? this.requiredPartQty,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}

class MaintenanceTicketUpdateTable
    extends _is.UpdateTable<MaintenanceTicketTable> {
  MaintenanceTicketUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> ticketCode(String value) => _is.ColumnValue(
    table.ticketCode,
    value,
  );

  _is.ColumnValue<String, String> machineCode(String value) => _is.ColumnValue(
    table.machineCode,
    value,
  );

  _is.ColumnValue<String, String> incidentCode(String? value) =>
      _is.ColumnValue(
        table.incidentCode,
        value,
      );

  _is.ColumnValue<String, String> issueSummary(String value) => _is.ColumnValue(
    table.issueSummary,
    value,
  );

  _is.ColumnValue<String, String> rootCause(String value) => _is.ColumnValue(
    table.rootCause,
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

  _is.ColumnValue<double, double> estimatedMinutes(double value) =>
      _is.ColumnValue(
        table.estimatedMinutes,
        value,
      );

  _is.ColumnValue<double, double> estimatedCost(double value) =>
      _is.ColumnValue(
        table.estimatedCost,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class MaintenanceTicketTable extends _is.Table<int?> {
  MaintenanceTicketTable({super.tableRelation})
    : super(tableName: 'maintenance_ticket') {
    updateTable = MaintenanceTicketUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    ticketCode = _is.ColumnString(
      'ticketCode',
      this,
    );
    machineCode = _is.ColumnString(
      'machineCode',
      this,
    );
    incidentCode = _is.ColumnString(
      'incidentCode',
      this,
    );
    issueSummary = _is.ColumnString(
      'issueSummary',
      this,
    );
    rootCause = _is.ColumnString(
      'rootCause',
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
    estimatedMinutes = _is.ColumnDouble(
      'estimatedMinutes',
      this,
    );
    estimatedCost = _is.ColumnDouble(
      'estimatedCost',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final MaintenanceTicketUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString ticketCode;

  late final _is.ColumnString machineCode;

  late final _is.ColumnString incidentCode;

  late final _is.ColumnString issueSummary;

  late final _is.ColumnString rootCause;

  late final _is.ColumnString requiredPartSku;

  late final _is.ColumnInt requiredPartQty;

  late final _is.ColumnDouble estimatedMinutes;

  late final _is.ColumnDouble estimatedCost;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    ticketCode,
    machineCode,
    incidentCode,
    issueSummary,
    rootCause,
    requiredPartSku,
    requiredPartQty,
    estimatedMinutes,
    estimatedCost,
    status,
    createdAt,
    completedAt,
  ];
}

class MaintenanceTicketInclude extends _is.IncludeObject {
  MaintenanceTicketInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaintenanceTicket.t;
}

class MaintenanceTicketIncludeList extends _is.IncludeList {
  MaintenanceTicketIncludeList._({
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaintenanceTicket.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaintenanceTicket.t;
}

class MaintenanceTicketRepository {
  const MaintenanceTicketRepository._();

  /// Returns a list of [MaintenanceTicket]s matching the given query parameters.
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
  Future<List<MaintenanceTicket>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaintenanceTicket>(
      where: where?.call(MaintenanceTicket.t),
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaintenanceTicket]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaintenanceTicket.t`.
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
  _ida.Stream<List<MaintenanceTicket>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaintenanceTicket>(
      where: where?.call(MaintenanceTicket.t),
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaintenanceTicket] matching the given query parameters.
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
  Future<MaintenanceTicket?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    int? offset,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaintenanceTicket>(
      where: where?.call(MaintenanceTicket.t),
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaintenanceTicket] by its [id] or null if no such row exists.
  Future<MaintenanceTicket?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaintenanceTicket>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaintenanceTicket]s in the list and returns the inserted rows.
  ///
  /// The returned [MaintenanceTicket]s will have their `id` fields set.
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
  Future<List<MaintenanceTicket>> insert(
    _is.DatabaseSession session,
    List<MaintenanceTicket> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaintenanceTicket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaintenanceTicket] and returns the inserted row.
  ///
  /// The returned [MaintenanceTicket] will have its `id` field set.
  Future<MaintenanceTicket> insertRow(
    _is.DatabaseSession session,
    MaintenanceTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaintenanceTicket>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaintenanceTicket]s in the list and returns the resulting rows.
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
  /// The returned [MaintenanceTicket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaintenanceTicket>> upsert(
    _is.DatabaseSession session,
    List<MaintenanceTicket> rows, {
    required _is.ColumnSelections<MaintenanceTicketTable> conflictColumns,
    _is.ColumnSelections<MaintenanceTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaintenanceTicket>(
      rows,
      conflictColumns: conflictColumns(MaintenanceTicket.t),
      updateColumns: updateColumns?.call(MaintenanceTicket.t),
      updateWhere: updateWhere?.call(MaintenanceTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaintenanceTicket] and returns the resulting row.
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
  /// The returned [MaintenanceTicket] will have its `id` field set.
  Future<MaintenanceTicket?> upsertRow(
    _is.DatabaseSession session,
    MaintenanceTicket row, {
    required _is.ColumnSelections<MaintenanceTicketTable> conflictColumns,
    _is.ColumnSelections<MaintenanceTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaintenanceTicket>(
      row,
      conflictColumns: conflictColumns(MaintenanceTicket.t),
      updateColumns: updateColumns?.call(MaintenanceTicket.t),
      updateWhere: updateWhere?.call(MaintenanceTicket.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaintenanceTicket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaintenanceTicket>> update(
    _is.DatabaseSession session,
    List<MaintenanceTicket> rows, {
    _is.ColumnSelections<MaintenanceTicketTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaintenanceTicket>(
      rows,
      columns: columns?.call(MaintenanceTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaintenanceTicket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaintenanceTicket> updateRow(
    _is.DatabaseSession session,
    MaintenanceTicket row, {
    _is.ColumnSelections<MaintenanceTicketTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaintenanceTicket>(
      row,
      columns: columns?.call(MaintenanceTicket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaintenanceTicket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaintenanceTicket?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaintenanceTicketUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaintenanceTicket>(
      id,
      columnValues: columnValues(MaintenanceTicket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaintenanceTicket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaintenanceTicket>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaintenanceTicketUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MaintenanceTicketTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaintenanceTicket>(
      columnValues: columnValues(MaintenanceTicket.t.updateTable),
      where: where(MaintenanceTicket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaintenanceTicket]s in the list and returns the deleted rows.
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
  Future<List<MaintenanceTicket>> delete(
    _is.DatabaseSession session,
    List<MaintenanceTicket> rows, {
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaintenanceTicket>(
      rows,
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaintenanceTicket].
  Future<MaintenanceTicket> deleteRow(
    _is.DatabaseSession session,
    MaintenanceTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaintenanceTicket>(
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
  Future<List<MaintenanceTicket>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaintenanceTicketTable> where,
    _is.OrderByBuilder<MaintenanceTicketTable>? orderBy,
    _is.OrderByListBuilder<MaintenanceTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaintenanceTicket>(
      where: where(MaintenanceTicket.t),
      orderBy: orderBy?.call(MaintenanceTicket.t),
      orderByList: orderByList?.call(MaintenanceTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaintenanceTicketTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaintenanceTicket>(
      where: where?.call(MaintenanceTicket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaintenanceTicket] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaintenanceTicketTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaintenanceTicket>(
      where: where(MaintenanceTicket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
