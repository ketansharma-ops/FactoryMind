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

abstract class Incident
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Incident._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.machineCode,
    required this.faultType,
    required this.severity,
    required this.title,
    required this.description,
    required this.status,
    required this.stateVersionAtCreate,
    required this.impactedMachinesJson,
    required this.impactedOrdersJson,
    required this.impactedBatchesJson,
    required this.aiModeUsed,
    this.scenarioKey,
    required this.detectedAtSimMin,
    this.resolvedAtSimMin,
    this.resolutionSummary,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Incident({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String machineCode,
    required String faultType,
    required String severity,
    required String title,
    required String description,
    required String status,
    required int stateVersionAtCreate,
    required String impactedMachinesJson,
    required String impactedOrdersJson,
    required String impactedBatchesJson,
    required String aiModeUsed,
    String? scenarioKey,
    required double detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      faultType: jsonSerialization['faultType'] as String,
      severity: jsonSerialization['severity'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String,
      stateVersionAtCreate: jsonSerialization['stateVersionAtCreate'] as int,
      impactedMachinesJson: jsonSerialization['impactedMachinesJson'] as String,
      impactedOrdersJson: jsonSerialization['impactedOrdersJson'] as String,
      impactedBatchesJson: jsonSerialization['impactedBatchesJson'] as String,
      aiModeUsed: jsonSerialization['aiModeUsed'] as String,
      scenarioKey: jsonSerialization['scenarioKey'] as String?,
      detectedAtSimMin: (jsonSerialization['detectedAtSimMin'] as num)
          .toDouble(),
      resolvedAtSimMin: (jsonSerialization['resolvedAtSimMin'] as num?)
          ?.toDouble(),
      resolutionSummary: jsonSerialization['resolutionSummary'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = IncidentTable();

  static const db = IncidentRepository._();

  @override
  int? id;

  int factoryId;

  String incidentCode;

  String machineCode;

  String faultType;

  String severity;

  String title;

  String description;

  String status;

  int stateVersionAtCreate;

  String impactedMachinesJson;

  String impactedOrdersJson;

  String impactedBatchesJson;

  String aiModeUsed;

  String? scenarioKey;

  double detectedAtSimMin;

  double? resolvedAtSimMin;

  String? resolutionSummary;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Incident copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? machineCode,
    String? faultType,
    String? severity,
    String? title,
    String? description,
    String? status,
    int? stateVersionAtCreate,
    String? impactedMachinesJson,
    String? impactedOrdersJson,
    String? impactedBatchesJson,
    String? aiModeUsed,
    String? scenarioKey,
    double? detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'machineCode': machineCode,
      'faultType': faultType,
      'severity': severity,
      'title': title,
      'description': description,
      'status': status,
      'stateVersionAtCreate': stateVersionAtCreate,
      'impactedMachinesJson': impactedMachinesJson,
      'impactedOrdersJson': impactedOrdersJson,
      'impactedBatchesJson': impactedBatchesJson,
      'aiModeUsed': aiModeUsed,
      if (scenarioKey != null) 'scenarioKey': scenarioKey,
      'detectedAtSimMin': detectedAtSimMin,
      if (resolvedAtSimMin != null) 'resolvedAtSimMin': resolvedAtSimMin,
      if (resolutionSummary != null) 'resolutionSummary': resolutionSummary,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'machineCode': machineCode,
      'faultType': faultType,
      'severity': severity,
      'title': title,
      'description': description,
      'status': status,
      'stateVersionAtCreate': stateVersionAtCreate,
      'impactedMachinesJson': impactedMachinesJson,
      'impactedOrdersJson': impactedOrdersJson,
      'impactedBatchesJson': impactedBatchesJson,
      'aiModeUsed': aiModeUsed,
      if (scenarioKey != null) 'scenarioKey': scenarioKey,
      'detectedAtSimMin': detectedAtSimMin,
      if (resolvedAtSimMin != null) 'resolvedAtSimMin': resolvedAtSimMin,
      if (resolutionSummary != null) 'resolutionSummary': resolutionSummary,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static IncidentInclude include() {
    return IncidentInclude._();
  }

  static IncidentIncludeList includeList({
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    IncidentInclude? include,
  }) {
    return IncidentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String machineCode,
    required String faultType,
    required String severity,
    required String title,
    required String description,
    required String status,
    required int stateVersionAtCreate,
    required String impactedMachinesJson,
    required String impactedOrdersJson,
    required String impactedBatchesJson,
    required String aiModeUsed,
    String? scenarioKey,
    required double detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         machineCode: machineCode,
         faultType: faultType,
         severity: severity,
         title: title,
         description: description,
         status: status,
         stateVersionAtCreate: stateVersionAtCreate,
         impactedMachinesJson: impactedMachinesJson,
         impactedOrdersJson: impactedOrdersJson,
         impactedBatchesJson: impactedBatchesJson,
         aiModeUsed: aiModeUsed,
         scenarioKey: scenarioKey,
         detectedAtSimMin: detectedAtSimMin,
         resolvedAtSimMin: resolvedAtSimMin,
         resolutionSummary: resolutionSummary,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? machineCode,
    String? faultType,
    String? severity,
    String? title,
    String? description,
    String? status,
    int? stateVersionAtCreate,
    String? impactedMachinesJson,
    String? impactedOrdersJson,
    String? impactedBatchesJson,
    String? aiModeUsed,
    Object? scenarioKey = _Undefined,
    double? detectedAtSimMin,
    Object? resolvedAtSimMin = _Undefined,
    Object? resolutionSummary = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      machineCode: machineCode ?? this.machineCode,
      faultType: faultType ?? this.faultType,
      severity: severity ?? this.severity,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      stateVersionAtCreate: stateVersionAtCreate ?? this.stateVersionAtCreate,
      impactedMachinesJson: impactedMachinesJson ?? this.impactedMachinesJson,
      impactedOrdersJson: impactedOrdersJson ?? this.impactedOrdersJson,
      impactedBatchesJson: impactedBatchesJson ?? this.impactedBatchesJson,
      aiModeUsed: aiModeUsed ?? this.aiModeUsed,
      scenarioKey: scenarioKey is String? ? scenarioKey : this.scenarioKey,
      detectedAtSimMin: detectedAtSimMin ?? this.detectedAtSimMin,
      resolvedAtSimMin: resolvedAtSimMin is double?
          ? resolvedAtSimMin
          : this.resolvedAtSimMin,
      resolutionSummary: resolutionSummary is String?
          ? resolutionSummary
          : this.resolutionSummary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class IncidentUpdateTable extends _is.UpdateTable<IncidentTable> {
  IncidentUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> incidentCode(String value) => _is.ColumnValue(
    table.incidentCode,
    value,
  );

  _is.ColumnValue<String, String> machineCode(String value) => _is.ColumnValue(
    table.machineCode,
    value,
  );

  _is.ColumnValue<String, String> faultType(String value) => _is.ColumnValue(
    table.faultType,
    value,
  );

  _is.ColumnValue<String, String> severity(String value) => _is.ColumnValue(
    table.severity,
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

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> stateVersionAtCreate(int value) => _is.ColumnValue(
    table.stateVersionAtCreate,
    value,
  );

  _is.ColumnValue<String, String> impactedMachinesJson(String value) =>
      _is.ColumnValue(
        table.impactedMachinesJson,
        value,
      );

  _is.ColumnValue<String, String> impactedOrdersJson(String value) =>
      _is.ColumnValue(
        table.impactedOrdersJson,
        value,
      );

  _is.ColumnValue<String, String> impactedBatchesJson(String value) =>
      _is.ColumnValue(
        table.impactedBatchesJson,
        value,
      );

  _is.ColumnValue<String, String> aiModeUsed(String value) => _is.ColumnValue(
    table.aiModeUsed,
    value,
  );

  _is.ColumnValue<String, String> scenarioKey(String? value) => _is.ColumnValue(
    table.scenarioKey,
    value,
  );

  _is.ColumnValue<double, double> detectedAtSimMin(double value) =>
      _is.ColumnValue(
        table.detectedAtSimMin,
        value,
      );

  _is.ColumnValue<double, double> resolvedAtSimMin(double? value) =>
      _is.ColumnValue(
        table.resolvedAtSimMin,
        value,
      );

  _is.ColumnValue<String, String> resolutionSummary(String? value) =>
      _is.ColumnValue(
        table.resolutionSummary,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class IncidentTable extends _is.Table<int?> {
  IncidentTable({super.tableRelation}) : super(tableName: 'incident') {
    updateTable = IncidentUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    incidentCode = _is.ColumnString(
      'incidentCode',
      this,
    );
    machineCode = _is.ColumnString(
      'machineCode',
      this,
    );
    faultType = _is.ColumnString(
      'faultType',
      this,
    );
    severity = _is.ColumnString(
      'severity',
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
    status = _is.ColumnString(
      'status',
      this,
    );
    stateVersionAtCreate = _is.ColumnInt(
      'stateVersionAtCreate',
      this,
    );
    impactedMachinesJson = _is.ColumnString(
      'impactedMachinesJson',
      this,
    );
    impactedOrdersJson = _is.ColumnString(
      'impactedOrdersJson',
      this,
    );
    impactedBatchesJson = _is.ColumnString(
      'impactedBatchesJson',
      this,
    );
    aiModeUsed = _is.ColumnString(
      'aiModeUsed',
      this,
    );
    scenarioKey = _is.ColumnString(
      'scenarioKey',
      this,
    );
    detectedAtSimMin = _is.ColumnDouble(
      'detectedAtSimMin',
      this,
    );
    resolvedAtSimMin = _is.ColumnDouble(
      'resolvedAtSimMin',
      this,
    );
    resolutionSummary = _is.ColumnString(
      'resolutionSummary',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final IncidentUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString incidentCode;

  late final _is.ColumnString machineCode;

  late final _is.ColumnString faultType;

  late final _is.ColumnString severity;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString status;

  late final _is.ColumnInt stateVersionAtCreate;

  late final _is.ColumnString impactedMachinesJson;

  late final _is.ColumnString impactedOrdersJson;

  late final _is.ColumnString impactedBatchesJson;

  late final _is.ColumnString aiModeUsed;

  late final _is.ColumnString scenarioKey;

  late final _is.ColumnDouble detectedAtSimMin;

  late final _is.ColumnDouble resolvedAtSimMin;

  late final _is.ColumnString resolutionSummary;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    incidentCode,
    machineCode,
    faultType,
    severity,
    title,
    description,
    status,
    stateVersionAtCreate,
    impactedMachinesJson,
    impactedOrdersJson,
    impactedBatchesJson,
    aiModeUsed,
    scenarioKey,
    detectedAtSimMin,
    resolvedAtSimMin,
    resolutionSummary,
    createdAt,
    updatedAt,
  ];
}

class IncidentInclude extends _is.IncludeObject {
  IncidentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Incident.t;
}

class IncidentIncludeList extends _is.IncludeList {
  IncidentIncludeList._({
    _is.WhereExpressionBuilder<IncidentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Incident.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Incident.t;
}

class IncidentRepository {
  const IncidentRepository._();

  /// Returns a list of [Incident]s matching the given query parameters.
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
  Future<List<Incident>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Incident]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Incident.t`.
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
  _ida.Stream<List<Incident>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Incident] matching the given query parameters.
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
  Future<Incident?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Incident] by its [id] or null if no such row exists.
  Future<Incident?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Incident>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Incident]s in the list and returns the inserted rows.
  ///
  /// The returned [Incident]s will have their `id` fields set.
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
  Future<List<Incident>> insert(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Incident>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Incident] and returns the inserted row.
  ///
  /// The returned [Incident] will have its `id` field set.
  Future<Incident> insertRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Incident>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Incident]s in the list and returns the resulting rows.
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
  /// The returned [Incident]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> upsert(
    _is.DatabaseSession session,
    List<Incident> rows, {
    required _is.ColumnSelections<IncidentTable> conflictColumns,
    _is.ColumnSelections<IncidentTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Incident>(
      rows,
      conflictColumns: conflictColumns(Incident.t),
      updateColumns: updateColumns?.call(Incident.t),
      updateWhere: updateWhere?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Incident] and returns the resulting row.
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
  /// The returned [Incident] will have its `id` field set.
  Future<Incident?> upsertRow(
    _is.DatabaseSession session,
    Incident row, {
    required _is.ColumnSelections<IncidentTable> conflictColumns,
    _is.ColumnSelections<IncidentTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Incident>(
      row,
      conflictColumns: conflictColumns(Incident.t),
      updateColumns: updateColumns?.call(Incident.t),
      updateWhere: updateWhere?.call(Incident.t),
      transaction: transaction,
    );
  }

  /// Updates all [Incident]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> update(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.ColumnSelections<IncidentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Incident>(
      rows,
      columns: columns?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Incident]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Incident> updateRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.ColumnSelections<IncidentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Incident>(
      row,
      columns: columns?.call(Incident.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Incident] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Incident?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IncidentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Incident>(
      id,
      columnValues: columnValues(Incident.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Incident]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IncidentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IncidentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Incident>(
      columnValues: columnValues(Incident.t.updateTable),
      where: where(Incident.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Incident]s in the list and returns the deleted rows.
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
  Future<List<Incident>> delete(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Incident>(
      rows,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Incident].
  Future<Incident> deleteRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Incident>(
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
  Future<List<Incident>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentTable> where,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Incident>(
      where: where(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Incident>(
      where: where?.call(Incident.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Incident] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Incident>(
      where: where(Incident.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
