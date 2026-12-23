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

abstract class TelemetryReading
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TelemetryReading._({
    this.id,
    required this.factoryId,
    required this.machineCode,
    required this.simTick,
    required this.simMinutes,
    required this.temperature,
    required this.vibration,
    required this.loadPercent,
    required this.energyKw,
    required this.healthScore,
    required this.riskScore,
    required this.zScoreTemp,
    required this.zScoreVibration,
    required this.isAnomaly,
    required this.recordedAt,
  });

  factory TelemetryReading({
    int? id,
    required int factoryId,
    required String machineCode,
    required int simTick,
    required double simMinutes,
    required double temperature,
    required double vibration,
    required double loadPercent,
    required double energyKw,
    required double healthScore,
    required double riskScore,
    required double zScoreTemp,
    required double zScoreVibration,
    required bool isAnomaly,
    required DateTime recordedAt,
  }) = _TelemetryReadingImpl;

  factory TelemetryReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return TelemetryReading(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      machineCode: jsonSerialization['machineCode'] as String,
      simTick: jsonSerialization['simTick'] as int,
      simMinutes: (jsonSerialization['simMinutes'] as num).toDouble(),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      vibration: (jsonSerialization['vibration'] as num).toDouble(),
      loadPercent: (jsonSerialization['loadPercent'] as num).toDouble(),
      energyKw: (jsonSerialization['energyKw'] as num).toDouble(),
      healthScore: (jsonSerialization['healthScore'] as num).toDouble(),
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      zScoreTemp: (jsonSerialization['zScoreTemp'] as num).toDouble(),
      zScoreVibration: (jsonSerialization['zScoreVibration'] as num).toDouble(),
      isAnomaly: _is.BoolJsonExtension.fromJson(jsonSerialization['isAnomaly']),
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = TelemetryReadingTable();

  static const db = TelemetryReadingRepository._();

  @override
  int? id;

  int factoryId;

  String machineCode;

  int simTick;

  double simMinutes;

  double temperature;

  double vibration;

  double loadPercent;

  double energyKw;

  double healthScore;

  double riskScore;

  double zScoreTemp;

  double zScoreVibration;

  bool isAnomaly;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TelemetryReading copyWith({
    int? id,
    int? factoryId,
    String? machineCode,
    int? simTick,
    double? simMinutes,
    double? temperature,
    double? vibration,
    double? loadPercent,
    double? energyKw,
    double? healthScore,
    double? riskScore,
    double? zScoreTemp,
    double? zScoreVibration,
    bool? isAnomaly,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'machineCode': machineCode,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'temperature': temperature,
      'vibration': vibration,
      'loadPercent': loadPercent,
      'energyKw': energyKw,
      'healthScore': healthScore,
      'riskScore': riskScore,
      'zScoreTemp': zScoreTemp,
      'zScoreVibration': zScoreVibration,
      'isAnomaly': isAnomaly,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'machineCode': machineCode,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'temperature': temperature,
      'vibration': vibration,
      'loadPercent': loadPercent,
      'energyKw': energyKw,
      'healthScore': healthScore,
      'riskScore': riskScore,
      'zScoreTemp': zScoreTemp,
      'zScoreVibration': zScoreVibration,
      'isAnomaly': isAnomaly,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static TelemetryReadingInclude include() {
    return TelemetryReadingInclude._();
  }

  static TelemetryReadingIncludeList includeList({
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    TelemetryReadingInclude? include,
  }) {
    return TelemetryReadingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TelemetryReadingImpl extends TelemetryReading {
  _TelemetryReadingImpl({
    int? id,
    required int factoryId,
    required String machineCode,
    required int simTick,
    required double simMinutes,
    required double temperature,
    required double vibration,
    required double loadPercent,
    required double energyKw,
    required double healthScore,
    required double riskScore,
    required double zScoreTemp,
    required double zScoreVibration,
    required bool isAnomaly,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         machineCode: machineCode,
         simTick: simTick,
         simMinutes: simMinutes,
         temperature: temperature,
         vibration: vibration,
         loadPercent: loadPercent,
         energyKw: energyKw,
         healthScore: healthScore,
         riskScore: riskScore,
         zScoreTemp: zScoreTemp,
         zScoreVibration: zScoreVibration,
         isAnomaly: isAnomaly,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TelemetryReading copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? machineCode,
    int? simTick,
    double? simMinutes,
    double? temperature,
    double? vibration,
    double? loadPercent,
    double? energyKw,
    double? healthScore,
    double? riskScore,
    double? zScoreTemp,
    double? zScoreVibration,
    bool? isAnomaly,
    DateTime? recordedAt,
  }) {
    return TelemetryReading(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      machineCode: machineCode ?? this.machineCode,
      simTick: simTick ?? this.simTick,
      simMinutes: simMinutes ?? this.simMinutes,
      temperature: temperature ?? this.temperature,
      vibration: vibration ?? this.vibration,
      loadPercent: loadPercent ?? this.loadPercent,
      energyKw: energyKw ?? this.energyKw,
      healthScore: healthScore ?? this.healthScore,
      riskScore: riskScore ?? this.riskScore,
      zScoreTemp: zScoreTemp ?? this.zScoreTemp,
      zScoreVibration: zScoreVibration ?? this.zScoreVibration,
      isAnomaly: isAnomaly ?? this.isAnomaly,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class TelemetryReadingUpdateTable
    extends _is.UpdateTable<TelemetryReadingTable> {
  TelemetryReadingUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> machineCode(String value) => _is.ColumnValue(
    table.machineCode,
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

  _is.ColumnValue<double, double> temperature(double value) => _is.ColumnValue(
    table.temperature,
    value,
  );

  _is.ColumnValue<double, double> vibration(double value) => _is.ColumnValue(
    table.vibration,
    value,
  );

  _is.ColumnValue<double, double> loadPercent(double value) => _is.ColumnValue(
    table.loadPercent,
    value,
  );

  _is.ColumnValue<double, double> energyKw(double value) => _is.ColumnValue(
    table.energyKw,
    value,
  );

  _is.ColumnValue<double, double> healthScore(double value) => _is.ColumnValue(
    table.healthScore,
    value,
  );

  _is.ColumnValue<double, double> riskScore(double value) => _is.ColumnValue(
    table.riskScore,
    value,
  );

  _is.ColumnValue<double, double> zScoreTemp(double value) => _is.ColumnValue(
    table.zScoreTemp,
    value,
  );

  _is.ColumnValue<double, double> zScoreVibration(double value) =>
      _is.ColumnValue(
        table.zScoreVibration,
        value,
      );

  _is.ColumnValue<bool, bool> isAnomaly(bool value) => _is.ColumnValue(
    table.isAnomaly,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class TelemetryReadingTable extends _is.Table<int?> {
  TelemetryReadingTable({super.tableRelation})
    : super(tableName: 'telemetry_reading') {
    updateTable = TelemetryReadingUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    machineCode = _is.ColumnString(
      'machineCode',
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
    temperature = _is.ColumnDouble(
      'temperature',
      this,
    );
    vibration = _is.ColumnDouble(
      'vibration',
      this,
    );
    loadPercent = _is.ColumnDouble(
      'loadPercent',
      this,
    );
    energyKw = _is.ColumnDouble(
      'energyKw',
      this,
    );
    healthScore = _is.ColumnDouble(
      'healthScore',
      this,
    );
    riskScore = _is.ColumnDouble(
      'riskScore',
      this,
    );
    zScoreTemp = _is.ColumnDouble(
      'zScoreTemp',
      this,
    );
    zScoreVibration = _is.ColumnDouble(
      'zScoreVibration',
      this,
    );
    isAnomaly = _is.ColumnBool(
      'isAnomaly',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final TelemetryReadingUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString machineCode;

  late final _is.ColumnInt simTick;

  late final _is.ColumnDouble simMinutes;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnDouble vibration;

  late final _is.ColumnDouble loadPercent;

  late final _is.ColumnDouble energyKw;

  late final _is.ColumnDouble healthScore;

  late final _is.ColumnDouble riskScore;

  late final _is.ColumnDouble zScoreTemp;

  late final _is.ColumnDouble zScoreVibration;

  late final _is.ColumnBool isAnomaly;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    machineCode,
    simTick,
    simMinutes,
    temperature,
    vibration,
    loadPercent,
    energyKw,
    healthScore,
    riskScore,
    zScoreTemp,
    zScoreVibration,
    isAnomaly,
    recordedAt,
  ];
}

class TelemetryReadingInclude extends _is.IncludeObject {
  TelemetryReadingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TelemetryReading.t;
}

class TelemetryReadingIncludeList extends _is.IncludeList {
  TelemetryReadingIncludeList._({
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TelemetryReading.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TelemetryReading.t;
}

class TelemetryReadingRepository {
  const TelemetryReadingRepository._();

  /// Returns a list of [TelemetryReading]s matching the given query parameters.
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
  Future<List<TelemetryReading>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TelemetryReading]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TelemetryReading.t`.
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
  _ida.Stream<List<TelemetryReading>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TelemetryReading] matching the given query parameters.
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
  Future<TelemetryReading?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TelemetryReading] by its [id] or null if no such row exists.
  Future<TelemetryReading?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TelemetryReading>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TelemetryReading]s in the list and returns the inserted rows.
  ///
  /// The returned [TelemetryReading]s will have their `id` fields set.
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
  Future<List<TelemetryReading>> insert(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TelemetryReading>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TelemetryReading] and returns the inserted row.
  ///
  /// The returned [TelemetryReading] will have its `id` field set.
  Future<TelemetryReading> insertRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TelemetryReading>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TelemetryReading]s in the list and returns the resulting rows.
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
  /// The returned [TelemetryReading]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> upsert(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    required _is.ColumnSelections<TelemetryReadingTable> conflictColumns,
    _is.ColumnSelections<TelemetryReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<TelemetryReadingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TelemetryReading>(
      rows,
      conflictColumns: conflictColumns(TelemetryReading.t),
      updateColumns: updateColumns?.call(TelemetryReading.t),
      updateWhere: updateWhere?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TelemetryReading] and returns the resulting row.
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
  /// The returned [TelemetryReading] will have its `id` field set.
  Future<TelemetryReading?> upsertRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    required _is.ColumnSelections<TelemetryReadingTable> conflictColumns,
    _is.ColumnSelections<TelemetryReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<TelemetryReadingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TelemetryReading>(
      row,
      conflictColumns: conflictColumns(TelemetryReading.t),
      updateColumns: updateColumns?.call(TelemetryReading.t),
      updateWhere: updateWhere?.call(TelemetryReading.t),
      transaction: transaction,
    );
  }

  /// Updates all [TelemetryReading]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> update(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.ColumnSelections<TelemetryReadingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TelemetryReading>(
      rows,
      columns: columns?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TelemetryReading]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TelemetryReading> updateRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.ColumnSelections<TelemetryReadingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TelemetryReading>(
      row,
      columns: columns?.call(TelemetryReading.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TelemetryReading] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TelemetryReading?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TelemetryReadingUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TelemetryReading>(
      id,
      columnValues: columnValues(TelemetryReading.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TelemetryReading]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TelemetryReading>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TelemetryReadingUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TelemetryReading>(
      columnValues: columnValues(TelemetryReading.t.updateTable),
      where: where(TelemetryReading.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TelemetryReading]s in the list and returns the deleted rows.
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
  Future<List<TelemetryReading>> delete(
    _is.DatabaseSession session,
    List<TelemetryReading> rows, {
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TelemetryReading>(
      rows,
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TelemetryReading].
  Future<TelemetryReading> deleteRow(
    _is.DatabaseSession session,
    TelemetryReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TelemetryReading>(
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
  Future<List<TelemetryReading>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    _is.OrderByBuilder<TelemetryReadingTable>? orderBy,
    _is.OrderByListBuilder<TelemetryReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TelemetryReading>(
      where: where(TelemetryReading.t),
      orderBy: orderBy?.call(TelemetryReading.t),
      orderByList: orderByList?.call(TelemetryReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TelemetryReadingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TelemetryReading>(
      where: where?.call(TelemetryReading.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TelemetryReading] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TelemetryReadingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TelemetryReading>(
      where: where(TelemetryReading.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
