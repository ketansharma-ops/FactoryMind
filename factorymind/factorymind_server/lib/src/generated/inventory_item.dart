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

abstract class InventoryItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InventoryItem._({
    this.id,
    required this.factoryId,
    required this.sku,
    required this.name,
    required this.category,
    required this.compatibleMachines,
    required this.availableQty,
    required this.reservedQty,
    required this.minThreshold,
    required this.unitCost,
    required this.leadTimeMinutes,
    this.alternativeSku,
    required this.updatedAt,
  });

  factory InventoryItem({
    int? id,
    required int factoryId,
    required String sku,
    required String name,
    required String category,
    required String compatibleMachines,
    required int availableQty,
    required int reservedQty,
    required int minThreshold,
    required double unitCost,
    required int leadTimeMinutes,
    String? alternativeSku,
    required DateTime updatedAt,
  }) = _InventoryItemImpl;

  factory InventoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryItem(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      sku: jsonSerialization['sku'] as String,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      compatibleMachines: jsonSerialization['compatibleMachines'] as String,
      availableQty: jsonSerialization['availableQty'] as int,
      reservedQty: jsonSerialization['reservedQty'] as int,
      minThreshold: jsonSerialization['minThreshold'] as int,
      unitCost: (jsonSerialization['unitCost'] as num).toDouble(),
      leadTimeMinutes: jsonSerialization['leadTimeMinutes'] as int,
      alternativeSku: jsonSerialization['alternativeSku'] as String?,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = InventoryItemTable();

  static const db = InventoryItemRepository._();

  @override
  int? id;

  int factoryId;

  String sku;

  String name;

  String category;

  String compatibleMachines;

  int availableQty;

  int reservedQty;

  int minThreshold;

  double unitCost;

  int leadTimeMinutes;

  String? alternativeSku;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InventoryItem copyWith({
    int? id,
    int? factoryId,
    String? sku,
    String? name,
    String? category,
    String? compatibleMachines,
    int? availableQty,
    int? reservedQty,
    int? minThreshold,
    double? unitCost,
    int? leadTimeMinutes,
    String? alternativeSku,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'sku': sku,
      'name': name,
      'category': category,
      'compatibleMachines': compatibleMachines,
      'availableQty': availableQty,
      'reservedQty': reservedQty,
      'minThreshold': minThreshold,
      'unitCost': unitCost,
      'leadTimeMinutes': leadTimeMinutes,
      if (alternativeSku != null) 'alternativeSku': alternativeSku,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'sku': sku,
      'name': name,
      'category': category,
      'compatibleMachines': compatibleMachines,
      'availableQty': availableQty,
      'reservedQty': reservedQty,
      'minThreshold': minThreshold,
      'unitCost': unitCost,
      'leadTimeMinutes': leadTimeMinutes,
      if (alternativeSku != null) 'alternativeSku': alternativeSku,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static InventoryItemInclude include() {
    return InventoryItemInclude._();
  }

  static InventoryItemIncludeList includeList({
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    InventoryItemInclude? include,
  }) {
    return InventoryItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryItemImpl extends InventoryItem {
  _InventoryItemImpl({
    int? id,
    required int factoryId,
    required String sku,
    required String name,
    required String category,
    required String compatibleMachines,
    required int availableQty,
    required int reservedQty,
    required int minThreshold,
    required double unitCost,
    required int leadTimeMinutes,
    String? alternativeSku,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         sku: sku,
         name: name,
         category: category,
         compatibleMachines: compatibleMachines,
         availableQty: availableQty,
         reservedQty: reservedQty,
         minThreshold: minThreshold,
         unitCost: unitCost,
         leadTimeMinutes: leadTimeMinutes,
         alternativeSku: alternativeSku,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InventoryItem copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? sku,
    String? name,
    String? category,
    String? compatibleMachines,
    int? availableQty,
    int? reservedQty,
    int? minThreshold,
    double? unitCost,
    int? leadTimeMinutes,
    Object? alternativeSku = _Undefined,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      category: category ?? this.category,
      compatibleMachines: compatibleMachines ?? this.compatibleMachines,
      availableQty: availableQty ?? this.availableQty,
      reservedQty: reservedQty ?? this.reservedQty,
      minThreshold: minThreshold ?? this.minThreshold,
      unitCost: unitCost ?? this.unitCost,
      leadTimeMinutes: leadTimeMinutes ?? this.leadTimeMinutes,
      alternativeSku: alternativeSku is String?
          ? alternativeSku
          : this.alternativeSku,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class InventoryItemUpdateTable extends _is.UpdateTable<InventoryItemTable> {
  InventoryItemUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> sku(String value) => _is.ColumnValue(
    table.sku,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> compatibleMachines(String value) =>
      _is.ColumnValue(
        table.compatibleMachines,
        value,
      );

  _is.ColumnValue<int, int> availableQty(int value) => _is.ColumnValue(
    table.availableQty,
    value,
  );

  _is.ColumnValue<int, int> reservedQty(int value) => _is.ColumnValue(
    table.reservedQty,
    value,
  );

  _is.ColumnValue<int, int> minThreshold(int value) => _is.ColumnValue(
    table.minThreshold,
    value,
  );

  _is.ColumnValue<double, double> unitCost(double value) => _is.ColumnValue(
    table.unitCost,
    value,
  );

  _is.ColumnValue<int, int> leadTimeMinutes(int value) => _is.ColumnValue(
    table.leadTimeMinutes,
    value,
  );

  _is.ColumnValue<String, String> alternativeSku(String? value) =>
      _is.ColumnValue(
        table.alternativeSku,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class InventoryItemTable extends _is.Table<int?> {
  InventoryItemTable({super.tableRelation})
    : super(tableName: 'inventory_item') {
    updateTable = InventoryItemUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    sku = _is.ColumnString(
      'sku',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    compatibleMachines = _is.ColumnString(
      'compatibleMachines',
      this,
    );
    availableQty = _is.ColumnInt(
      'availableQty',
      this,
    );
    reservedQty = _is.ColumnInt(
      'reservedQty',
      this,
    );
    minThreshold = _is.ColumnInt(
      'minThreshold',
      this,
    );
    unitCost = _is.ColumnDouble(
      'unitCost',
      this,
    );
    leadTimeMinutes = _is.ColumnInt(
      'leadTimeMinutes',
      this,
    );
    alternativeSku = _is.ColumnString(
      'alternativeSku',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final InventoryItemUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString sku;

  late final _is.ColumnString name;

  late final _is.ColumnString category;

  late final _is.ColumnString compatibleMachines;

  late final _is.ColumnInt availableQty;

  late final _is.ColumnInt reservedQty;

  late final _is.ColumnInt minThreshold;

  late final _is.ColumnDouble unitCost;

  late final _is.ColumnInt leadTimeMinutes;

  late final _is.ColumnString alternativeSku;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    sku,
    name,
    category,
    compatibleMachines,
    availableQty,
    reservedQty,
    minThreshold,
    unitCost,
    leadTimeMinutes,
    alternativeSku,
    updatedAt,
  ];
}

class InventoryItemInclude extends _is.IncludeObject {
  InventoryItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => InventoryItem.t;
}

class InventoryItemIncludeList extends _is.IncludeList {
  InventoryItemIncludeList._({
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InventoryItem.t;
}

class InventoryItemRepository {
  const InventoryItemRepository._();

  /// Returns a list of [InventoryItem]s matching the given query parameters.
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
  Future<List<InventoryItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryItem>(
      where: where?.call(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InventoryItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InventoryItem.t`.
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
  _ida.Stream<List<InventoryItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InventoryItem>(
      where: where?.call(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InventoryItem] matching the given query parameters.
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
  Future<InventoryItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryItem>(
      where: where?.call(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryItem] by its [id] or null if no such row exists.
  Future<InventoryItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryItem]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryItem]s will have their `id` fields set.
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
  Future<List<InventoryItem>> insert(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InventoryItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InventoryItem] and returns the inserted row.
  ///
  /// The returned [InventoryItem] will have its `id` field set.
  Future<InventoryItem> insertRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InventoryItem]s in the list and returns the resulting rows.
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
  /// The returned [InventoryItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> upsert(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    required _is.ColumnSelections<InventoryItemTable> conflictColumns,
    _is.ColumnSelections<InventoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InventoryItem>(
      rows,
      conflictColumns: conflictColumns(InventoryItem.t),
      updateColumns: updateColumns?.call(InventoryItem.t),
      updateWhere: updateWhere?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InventoryItem] and returns the resulting row.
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
  /// The returned [InventoryItem] will have its `id` field set.
  Future<InventoryItem?> upsertRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    required _is.ColumnSelections<InventoryItemTable> conflictColumns,
    _is.ColumnSelections<InventoryItemTable>? updateColumns,
    _is.WhereExpressionBuilder<InventoryItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InventoryItem>(
      row,
      conflictColumns: conflictColumns(InventoryItem.t),
      updateColumns: updateColumns?.call(InventoryItem.t),
      updateWhere: updateWhere?.call(InventoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> update(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.ColumnSelections<InventoryItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InventoryItem>(
      rows,
      columns: columns?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InventoryItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryItem> updateRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.ColumnSelections<InventoryItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryItem>(
      row,
      columns: columns?.call(InventoryItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InventoryItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryItem>(
      id,
      columnValues: columnValues(InventoryItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InventoryItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InventoryItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InventoryItem>(
      columnValues: columnValues(InventoryItem.t.updateTable),
      where: where(InventoryItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InventoryItem]s in the list and returns the deleted rows.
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
  Future<List<InventoryItem>> delete(
    _is.DatabaseSession session,
    List<InventoryItem> rows, {
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InventoryItem>(
      rows,
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InventoryItem].
  Future<InventoryItem> deleteRow(
    _is.DatabaseSession session,
    InventoryItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryItem>(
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
  Future<List<InventoryItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    _is.OrderByBuilder<InventoryItemTable>? orderBy,
    _is.OrderByListBuilder<InventoryItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InventoryItem>(
      where: where(InventoryItem.t),
      orderBy: orderBy?.call(InventoryItem.t),
      orderByList: orderByList?.call(InventoryItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InventoryItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InventoryItem>(
      where: where?.call(InventoryItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InventoryItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryItem>(
      where: where(InventoryItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
