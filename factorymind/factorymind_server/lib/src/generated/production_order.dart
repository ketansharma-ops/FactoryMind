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

abstract class ProductionOrder
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProductionOrder._({
    this.id,
    required this.factoryId,
    required this.orderCode,
    required this.productType,
    required this.quantity,
    required this.completedQty,
    required this.priority,
    required this.deadlineMinutes,
    required this.estimatedCompletionMinutes,
    required this.currentStage,
    required this.status,
    required this.progressPercent,
    this.affectedByMachine,
    required this.isUrgentDemo,
    required this.updatedAt,
  });

  factory ProductionOrder({
    int? id,
    required int factoryId,
    required String orderCode,
    required String productType,
    required int quantity,
    required int completedQty,
    required String priority,
    required double deadlineMinutes,
    required double estimatedCompletionMinutes,
    required String currentStage,
    required String status,
    required double progressPercent,
    String? affectedByMachine,
    required bool isUrgentDemo,
    required DateTime updatedAt,
  }) = _ProductionOrderImpl;

  factory ProductionOrder.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductionOrder(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      orderCode: jsonSerialization['orderCode'] as String,
      productType: jsonSerialization['productType'] as String,
      quantity: jsonSerialization['quantity'] as int,
      completedQty: jsonSerialization['completedQty'] as int,
      priority: jsonSerialization['priority'] as String,
      deadlineMinutes: (jsonSerialization['deadlineMinutes'] as num).toDouble(),
      estimatedCompletionMinutes:
          (jsonSerialization['estimatedCompletionMinutes'] as num).toDouble(),
      currentStage: jsonSerialization['currentStage'] as String,
      status: jsonSerialization['status'] as String,
      progressPercent: (jsonSerialization['progressPercent'] as num).toDouble(),
      affectedByMachine: jsonSerialization['affectedByMachine'] as String?,
      isUrgentDemo: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isUrgentDemo'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ProductionOrderTable();

  static const db = ProductionOrderRepository._();

  @override
  int? id;

  int factoryId;

  String orderCode;

  String productType;

  int quantity;

  int completedQty;

  String priority;

  double deadlineMinutes;

  double estimatedCompletionMinutes;

  String currentStage;

  String status;

  double progressPercent;

  String? affectedByMachine;

  bool isUrgentDemo;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProductionOrder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProductionOrder copyWith({
    int? id,
    int? factoryId,
    String? orderCode,
    String? productType,
    int? quantity,
    int? completedQty,
    String? priority,
    double? deadlineMinutes,
    double? estimatedCompletionMinutes,
    String? currentStage,
    String? status,
    double? progressPercent,
    String? affectedByMachine,
    bool? isUrgentDemo,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductionOrder',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'productType': productType,
      'quantity': quantity,
      'completedQty': completedQty,
      'priority': priority,
      'deadlineMinutes': deadlineMinutes,
      'estimatedCompletionMinutes': estimatedCompletionMinutes,
      'currentStage': currentStage,
      'status': status,
      'progressPercent': progressPercent,
      if (affectedByMachine != null) 'affectedByMachine': affectedByMachine,
      'isUrgentDemo': isUrgentDemo,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductionOrder',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'productType': productType,
      'quantity': quantity,
      'completedQty': completedQty,
      'priority': priority,
      'deadlineMinutes': deadlineMinutes,
      'estimatedCompletionMinutes': estimatedCompletionMinutes,
      'currentStage': currentStage,
      'status': status,
      'progressPercent': progressPercent,
      if (affectedByMachine != null) 'affectedByMachine': affectedByMachine,
      'isUrgentDemo': isUrgentDemo,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProductionOrderInclude include() {
    return ProductionOrderInclude._();
  }

  static ProductionOrderIncludeList includeList({
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    ProductionOrderInclude? include,
  }) {
    return ProductionOrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductionOrderImpl extends ProductionOrder {
  _ProductionOrderImpl({
    int? id,
    required int factoryId,
    required String orderCode,
    required String productType,
    required int quantity,
    required int completedQty,
    required String priority,
    required double deadlineMinutes,
    required double estimatedCompletionMinutes,
    required String currentStage,
    required String status,
    required double progressPercent,
    String? affectedByMachine,
    required bool isUrgentDemo,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         orderCode: orderCode,
         productType: productType,
         quantity: quantity,
         completedQty: completedQty,
         priority: priority,
         deadlineMinutes: deadlineMinutes,
         estimatedCompletionMinutes: estimatedCompletionMinutes,
         currentStage: currentStage,
         status: status,
         progressPercent: progressPercent,
         affectedByMachine: affectedByMachine,
         isUrgentDemo: isUrgentDemo,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProductionOrder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProductionOrder copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? orderCode,
    String? productType,
    int? quantity,
    int? completedQty,
    String? priority,
    double? deadlineMinutes,
    double? estimatedCompletionMinutes,
    String? currentStage,
    String? status,
    double? progressPercent,
    Object? affectedByMachine = _Undefined,
    bool? isUrgentDemo,
    DateTime? updatedAt,
  }) {
    return ProductionOrder(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      orderCode: orderCode ?? this.orderCode,
      productType: productType ?? this.productType,
      quantity: quantity ?? this.quantity,
      completedQty: completedQty ?? this.completedQty,
      priority: priority ?? this.priority,
      deadlineMinutes: deadlineMinutes ?? this.deadlineMinutes,
      estimatedCompletionMinutes:
          estimatedCompletionMinutes ?? this.estimatedCompletionMinutes,
      currentStage: currentStage ?? this.currentStage,
      status: status ?? this.status,
      progressPercent: progressPercent ?? this.progressPercent,
      affectedByMachine: affectedByMachine is String?
          ? affectedByMachine
          : this.affectedByMachine,
      isUrgentDemo: isUrgentDemo ?? this.isUrgentDemo,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProductionOrderUpdateTable extends _is.UpdateTable<ProductionOrderTable> {
  ProductionOrderUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> orderCode(String value) => _is.ColumnValue(
    table.orderCode,
    value,
  );

  _is.ColumnValue<String, String> productType(String value) => _is.ColumnValue(
    table.productType,
    value,
  );

  _is.ColumnValue<int, int> quantity(int value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<int, int> completedQty(int value) => _is.ColumnValue(
    table.completedQty,
    value,
  );

  _is.ColumnValue<String, String> priority(String value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<double, double> deadlineMinutes(double value) =>
      _is.ColumnValue(
        table.deadlineMinutes,
        value,
      );

  _is.ColumnValue<double, double> estimatedCompletionMinutes(double value) =>
      _is.ColumnValue(
        table.estimatedCompletionMinutes,
        value,
      );

  _is.ColumnValue<String, String> currentStage(String value) => _is.ColumnValue(
    table.currentStage,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> progressPercent(double value) =>
      _is.ColumnValue(
        table.progressPercent,
        value,
      );

  _is.ColumnValue<String, String> affectedByMachine(String? value) =>
      _is.ColumnValue(
        table.affectedByMachine,
        value,
      );

  _is.ColumnValue<bool, bool> isUrgentDemo(bool value) => _is.ColumnValue(
    table.isUrgentDemo,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ProductionOrderTable extends _is.Table<int?> {
  ProductionOrderTable({super.tableRelation})
    : super(tableName: 'production_order') {
    updateTable = ProductionOrderUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    orderCode = _is.ColumnString(
      'orderCode',
      this,
    );
    productType = _is.ColumnString(
      'productType',
      this,
    );
    quantity = _is.ColumnInt(
      'quantity',
      this,
    );
    completedQty = _is.ColumnInt(
      'completedQty',
      this,
    );
    priority = _is.ColumnString(
      'priority',
      this,
    );
    deadlineMinutes = _is.ColumnDouble(
      'deadlineMinutes',
      this,
    );
    estimatedCompletionMinutes = _is.ColumnDouble(
      'estimatedCompletionMinutes',
      this,
    );
    currentStage = _is.ColumnString(
      'currentStage',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    progressPercent = _is.ColumnDouble(
      'progressPercent',
      this,
    );
    affectedByMachine = _is.ColumnString(
      'affectedByMachine',
      this,
    );
    isUrgentDemo = _is.ColumnBool(
      'isUrgentDemo',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final ProductionOrderUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString orderCode;

  late final _is.ColumnString productType;

  late final _is.ColumnInt quantity;

  late final _is.ColumnInt completedQty;

  late final _is.ColumnString priority;

  late final _is.ColumnDouble deadlineMinutes;

  late final _is.ColumnDouble estimatedCompletionMinutes;

  late final _is.ColumnString currentStage;

  late final _is.ColumnString status;

  late final _is.ColumnDouble progressPercent;

  late final _is.ColumnString affectedByMachine;

  late final _is.ColumnBool isUrgentDemo;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    orderCode,
    productType,
    quantity,
    completedQty,
    priority,
    deadlineMinutes,
    estimatedCompletionMinutes,
    currentStage,
    status,
    progressPercent,
    affectedByMachine,
    isUrgentDemo,
    updatedAt,
  ];
}

class ProductionOrderInclude extends _is.IncludeObject {
  ProductionOrderInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProductionOrder.t;
}

class ProductionOrderIncludeList extends _is.IncludeList {
  ProductionOrderIncludeList._({
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProductionOrder.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProductionOrder.t;
}

class ProductionOrderRepository {
  const ProductionOrderRepository._();

  /// Returns a list of [ProductionOrder]s matching the given query parameters.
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
  Future<List<ProductionOrder>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProductionOrder>(
      where: where?.call(ProductionOrder.t),
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProductionOrder]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProductionOrder.t`.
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
  _ida.Stream<List<ProductionOrder>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProductionOrder>(
      where: where?.call(ProductionOrder.t),
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProductionOrder] matching the given query parameters.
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
  Future<ProductionOrder?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    int? offset,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProductionOrder>(
      where: where?.call(ProductionOrder.t),
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProductionOrder] by its [id] or null if no such row exists.
  Future<ProductionOrder?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProductionOrder>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProductionOrder]s in the list and returns the inserted rows.
  ///
  /// The returned [ProductionOrder]s will have their `id` fields set.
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
  Future<List<ProductionOrder>> insert(
    _is.DatabaseSession session,
    List<ProductionOrder> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProductionOrder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProductionOrder] and returns the inserted row.
  ///
  /// The returned [ProductionOrder] will have its `id` field set.
  Future<ProductionOrder> insertRow(
    _is.DatabaseSession session,
    ProductionOrder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProductionOrder>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProductionOrder]s in the list and returns the resulting rows.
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
  /// The returned [ProductionOrder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductionOrder>> upsert(
    _is.DatabaseSession session,
    List<ProductionOrder> rows, {
    required _is.ColumnSelections<ProductionOrderTable> conflictColumns,
    _is.ColumnSelections<ProductionOrderTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductionOrderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProductionOrder>(
      rows,
      conflictColumns: conflictColumns(ProductionOrder.t),
      updateColumns: updateColumns?.call(ProductionOrder.t),
      updateWhere: updateWhere?.call(ProductionOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProductionOrder] and returns the resulting row.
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
  /// The returned [ProductionOrder] will have its `id` field set.
  Future<ProductionOrder?> upsertRow(
    _is.DatabaseSession session,
    ProductionOrder row, {
    required _is.ColumnSelections<ProductionOrderTable> conflictColumns,
    _is.ColumnSelections<ProductionOrderTable>? updateColumns,
    _is.WhereExpressionBuilder<ProductionOrderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProductionOrder>(
      row,
      conflictColumns: conflictColumns(ProductionOrder.t),
      updateColumns: updateColumns?.call(ProductionOrder.t),
      updateWhere: updateWhere?.call(ProductionOrder.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProductionOrder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductionOrder>> update(
    _is.DatabaseSession session,
    List<ProductionOrder> rows, {
    _is.ColumnSelections<ProductionOrderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProductionOrder>(
      rows,
      columns: columns?.call(ProductionOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProductionOrder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProductionOrder> updateRow(
    _is.DatabaseSession session,
    ProductionOrder row, {
    _is.ColumnSelections<ProductionOrderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProductionOrder>(
      row,
      columns: columns?.call(ProductionOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProductionOrder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProductionOrder?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProductionOrderUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProductionOrder>(
      id,
      columnValues: columnValues(ProductionOrder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProductionOrder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProductionOrder>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProductionOrderUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProductionOrderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProductionOrder>(
      columnValues: columnValues(ProductionOrder.t.updateTable),
      where: where(ProductionOrder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProductionOrder]s in the list and returns the deleted rows.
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
  Future<List<ProductionOrder>> delete(
    _is.DatabaseSession session,
    List<ProductionOrder> rows, {
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProductionOrder>(
      rows,
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProductionOrder].
  Future<ProductionOrder> deleteRow(
    _is.DatabaseSession session,
    ProductionOrder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProductionOrder>(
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
  Future<List<ProductionOrder>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductionOrderTable> where,
    _is.OrderByBuilder<ProductionOrderTable>? orderBy,
    _is.OrderByListBuilder<ProductionOrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProductionOrder>(
      where: where(ProductionOrder.t),
      orderBy: orderBy?.call(ProductionOrder.t),
      orderByList: orderByList?.call(ProductionOrder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProductionOrderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProductionOrder>(
      where: where?.call(ProductionOrder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProductionOrder] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProductionOrderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProductionOrder>(
      where: where(ProductionOrder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
