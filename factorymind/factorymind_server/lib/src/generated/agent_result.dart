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

abstract class AgentResult
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AgentResult._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.orchestratorRunId,
    required this.agentName,
    required this.agentIndex,
    required this.roleLabel,
    required this.status,
    required this.taskSummary,
    required this.decisionSummary,
    required this.evidenceJson,
    required this.toolCallsJson,
    required this.confidence,
    required this.durationMs,
    this.errorMessage,
    required this.createdAt,
  });

  factory AgentResult({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String agentName,
    required int agentIndex,
    required String roleLabel,
    required String status,
    required String taskSummary,
    required String decisionSummary,
    required String evidenceJson,
    required String toolCallsJson,
    required double confidence,
    required int durationMs,
    String? errorMessage,
    required DateTime createdAt,
  }) = _AgentResultImpl;

  factory AgentResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentResult(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      orchestratorRunId: jsonSerialization['orchestratorRunId'] as String,
      agentName: jsonSerialization['agentName'] as String,
      agentIndex: jsonSerialization['agentIndex'] as int,
      roleLabel: jsonSerialization['roleLabel'] as String,
      status: jsonSerialization['status'] as String,
      taskSummary: jsonSerialization['taskSummary'] as String,
      decisionSummary: jsonSerialization['decisionSummary'] as String,
      evidenceJson: jsonSerialization['evidenceJson'] as String,
      toolCallsJson: jsonSerialization['toolCallsJson'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      durationMs: jsonSerialization['durationMs'] as int,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AgentResultTable();

  static const db = AgentResultRepository._();

  @override
  int? id;

  int factoryId;

  String incidentCode;

  String orchestratorRunId;

  String agentName;

  int agentIndex;

  String roleLabel;

  String status;

  String taskSummary;

  String decisionSummary;

  String evidenceJson;

  String toolCallsJson;

  double confidence;

  int durationMs;

  String? errorMessage;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AgentResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AgentResult copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? agentName,
    int? agentIndex,
    String? roleLabel,
    String? status,
    String? taskSummary,
    String? decisionSummary,
    String? evidenceJson,
    String? toolCallsJson,
    double? confidence,
    int? durationMs,
    String? errorMessage,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentResult',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'agentName': agentName,
      'agentIndex': agentIndex,
      'roleLabel': roleLabel,
      'status': status,
      'taskSummary': taskSummary,
      'decisionSummary': decisionSummary,
      'evidenceJson': evidenceJson,
      'toolCallsJson': toolCallsJson,
      'confidence': confidence,
      'durationMs': durationMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentResult',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'agentName': agentName,
      'agentIndex': agentIndex,
      'roleLabel': roleLabel,
      'status': status,
      'taskSummary': taskSummary,
      'decisionSummary': decisionSummary,
      'evidenceJson': evidenceJson,
      'toolCallsJson': toolCallsJson,
      'confidence': confidence,
      'durationMs': durationMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  static AgentResultInclude include() {
    return AgentResultInclude._();
  }

  static AgentResultIncludeList includeList({
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    AgentResultInclude? include,
  }) {
    return AgentResultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentResultImpl extends AgentResult {
  _AgentResultImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String agentName,
    required int agentIndex,
    required String roleLabel,
    required String status,
    required String taskSummary,
    required String decisionSummary,
    required String evidenceJson,
    required String toolCallsJson,
    required double confidence,
    required int durationMs,
    String? errorMessage,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         orchestratorRunId: orchestratorRunId,
         agentName: agentName,
         agentIndex: agentIndex,
         roleLabel: roleLabel,
         status: status,
         taskSummary: taskSummary,
         decisionSummary: decisionSummary,
         evidenceJson: evidenceJson,
         toolCallsJson: toolCallsJson,
         confidence: confidence,
         durationMs: durationMs,
         errorMessage: errorMessage,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AgentResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AgentResult copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? agentName,
    int? agentIndex,
    String? roleLabel,
    String? status,
    String? taskSummary,
    String? decisionSummary,
    String? evidenceJson,
    String? toolCallsJson,
    double? confidence,
    int? durationMs,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
  }) {
    return AgentResult(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      orchestratorRunId: orchestratorRunId ?? this.orchestratorRunId,
      agentName: agentName ?? this.agentName,
      agentIndex: agentIndex ?? this.agentIndex,
      roleLabel: roleLabel ?? this.roleLabel,
      status: status ?? this.status,
      taskSummary: taskSummary ?? this.taskSummary,
      decisionSummary: decisionSummary ?? this.decisionSummary,
      evidenceJson: evidenceJson ?? this.evidenceJson,
      toolCallsJson: toolCallsJson ?? this.toolCallsJson,
      confidence: confidence ?? this.confidence,
      durationMs: durationMs ?? this.durationMs,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AgentResultUpdateTable extends _is.UpdateTable<AgentResultTable> {
  AgentResultUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> incidentCode(String value) => _is.ColumnValue(
    table.incidentCode,
    value,
  );

  _is.ColumnValue<String, String> orchestratorRunId(String value) =>
      _is.ColumnValue(
        table.orchestratorRunId,
        value,
      );

  _is.ColumnValue<String, String> agentName(String value) => _is.ColumnValue(
    table.agentName,
    value,
  );

  _is.ColumnValue<int, int> agentIndex(int value) => _is.ColumnValue(
    table.agentIndex,
    value,
  );

  _is.ColumnValue<String, String> roleLabel(String value) => _is.ColumnValue(
    table.roleLabel,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> taskSummary(String value) => _is.ColumnValue(
    table.taskSummary,
    value,
  );

  _is.ColumnValue<String, String> decisionSummary(String value) =>
      _is.ColumnValue(
        table.decisionSummary,
        value,
      );

  _is.ColumnValue<String, String> evidenceJson(String value) => _is.ColumnValue(
    table.evidenceJson,
    value,
  );

  _is.ColumnValue<String, String> toolCallsJson(String value) =>
      _is.ColumnValue(
        table.toolCallsJson,
        value,
      );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<int, int> durationMs(int value) => _is.ColumnValue(
    table.durationMs,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AgentResultTable extends _is.Table<int?> {
  AgentResultTable({super.tableRelation}) : super(tableName: 'agent_result') {
    updateTable = AgentResultUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    incidentCode = _is.ColumnString(
      'incidentCode',
      this,
    );
    orchestratorRunId = _is.ColumnString(
      'orchestratorRunId',
      this,
    );
    agentName = _is.ColumnString(
      'agentName',
      this,
    );
    agentIndex = _is.ColumnInt(
      'agentIndex',
      this,
    );
    roleLabel = _is.ColumnString(
      'roleLabel',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    taskSummary = _is.ColumnString(
      'taskSummary',
      this,
    );
    decisionSummary = _is.ColumnString(
      'decisionSummary',
      this,
    );
    evidenceJson = _is.ColumnString(
      'evidenceJson',
      this,
    );
    toolCallsJson = _is.ColumnString(
      'toolCallsJson',
      this,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    durationMs = _is.ColumnInt(
      'durationMs',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AgentResultUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString incidentCode;

  late final _is.ColumnString orchestratorRunId;

  late final _is.ColumnString agentName;

  late final _is.ColumnInt agentIndex;

  late final _is.ColumnString roleLabel;

  late final _is.ColumnString status;

  late final _is.ColumnString taskSummary;

  late final _is.ColumnString decisionSummary;

  late final _is.ColumnString evidenceJson;

  late final _is.ColumnString toolCallsJson;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnInt durationMs;

  late final _is.ColumnString errorMessage;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    incidentCode,
    orchestratorRunId,
    agentName,
    agentIndex,
    roleLabel,
    status,
    taskSummary,
    decisionSummary,
    evidenceJson,
    toolCallsJson,
    confidence,
    durationMs,
    errorMessage,
    createdAt,
  ];
}

class AgentResultInclude extends _is.IncludeObject {
  AgentResultInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AgentResult.t;
}

class AgentResultIncludeList extends _is.IncludeList {
  AgentResultIncludeList._({
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AgentResult.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AgentResult.t;
}

class AgentResultRepository {
  const AgentResultRepository._();

  /// Returns a list of [AgentResult]s matching the given query parameters.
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
  Future<List<AgentResult>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AgentResult>(
      where: where?.call(AgentResult.t),
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AgentResult]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AgentResult.t`.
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
  _ida.Stream<List<AgentResult>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AgentResult>(
      where: where?.call(AgentResult.t),
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AgentResult] matching the given query parameters.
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
  Future<AgentResult?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    int? offset,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AgentResult>(
      where: where?.call(AgentResult.t),
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AgentResult] by its [id] or null if no such row exists.
  Future<AgentResult?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AgentResult>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AgentResult]s in the list and returns the inserted rows.
  ///
  /// The returned [AgentResult]s will have their `id` fields set.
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
  Future<List<AgentResult>> insert(
    _is.DatabaseSession session,
    List<AgentResult> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AgentResult>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AgentResult] and returns the inserted row.
  ///
  /// The returned [AgentResult] will have its `id` field set.
  Future<AgentResult> insertRow(
    _is.DatabaseSession session,
    AgentResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AgentResult>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AgentResult]s in the list and returns the resulting rows.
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
  /// The returned [AgentResult]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentResult>> upsert(
    _is.DatabaseSession session,
    List<AgentResult> rows, {
    required _is.ColumnSelections<AgentResultTable> conflictColumns,
    _is.ColumnSelections<AgentResultTable>? updateColumns,
    _is.WhereExpressionBuilder<AgentResultTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AgentResult>(
      rows,
      conflictColumns: conflictColumns(AgentResult.t),
      updateColumns: updateColumns?.call(AgentResult.t),
      updateWhere: updateWhere?.call(AgentResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AgentResult] and returns the resulting row.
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
  /// The returned [AgentResult] will have its `id` field set.
  Future<AgentResult?> upsertRow(
    _is.DatabaseSession session,
    AgentResult row, {
    required _is.ColumnSelections<AgentResultTable> conflictColumns,
    _is.ColumnSelections<AgentResultTable>? updateColumns,
    _is.WhereExpressionBuilder<AgentResultTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AgentResult>(
      row,
      conflictColumns: conflictColumns(AgentResult.t),
      updateColumns: updateColumns?.call(AgentResult.t),
      updateWhere: updateWhere?.call(AgentResult.t),
      transaction: transaction,
    );
  }

  /// Updates all [AgentResult]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentResult>> update(
    _is.DatabaseSession session,
    List<AgentResult> rows, {
    _is.ColumnSelections<AgentResultTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AgentResult>(
      rows,
      columns: columns?.call(AgentResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AgentResult]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AgentResult> updateRow(
    _is.DatabaseSession session,
    AgentResult row, {
    _is.ColumnSelections<AgentResultTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AgentResult>(
      row,
      columns: columns?.call(AgentResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AgentResult] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AgentResult?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AgentResultUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AgentResult>(
      id,
      columnValues: columnValues(AgentResult.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AgentResult]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentResult>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AgentResultUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AgentResultTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AgentResult>(
      columnValues: columnValues(AgentResult.t.updateTable),
      where: where(AgentResult.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AgentResult]s in the list and returns the deleted rows.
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
  Future<List<AgentResult>> delete(
    _is.DatabaseSession session,
    List<AgentResult> rows, {
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AgentResult>(
      rows,
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AgentResult].
  Future<AgentResult> deleteRow(
    _is.DatabaseSession session,
    AgentResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AgentResult>(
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
  Future<List<AgentResult>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AgentResultTable> where,
    _is.OrderByBuilder<AgentResultTable>? orderBy,
    _is.OrderByListBuilder<AgentResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AgentResult>(
      where: where(AgentResult.t),
      orderBy: orderBy?.call(AgentResult.t),
      orderByList: orderByList?.call(AgentResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentResultTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AgentResult>(
      where: where?.call(AgentResult.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AgentResult] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AgentResultTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AgentResult>(
      where: where(AgentResult.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
