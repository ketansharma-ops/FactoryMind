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

abstract class Machine
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Machine._({
    this.id,
    required this.factoryId,
    required this.machineCode,
    required this.name,
    required this.machineType,
    required this.zone,
    required this.status,
    required this.temperature,
    required this.nominalTemp,
    required this.maxTemp,
    required this.vibration,
    required this.nominalVibration,
    required this.maxVibration,
    required this.loadPercent,
    required this.energyKw,
    required this.healthScore,
    required this.riskScore,
    required this.processingCapacity,
    required this.currentCapacity,
    required this.queueLength,
    this.currentJobId,
    required this.downtimeMinutes,
    this.backupForCode,
    required this.posX,
    required this.posY,
    this.activeFaultType,
    this.anomalyReason,
    required this.ewmaTemp,
    required this.ewmaVibration,
    required this.wearFactor,
    this.lastMaintenanceAt,
    required this.updatedAt,
  });

  factory Machine({
    int? id,
    required int factoryId,
    required String machineCode,
    required String name,
    required String machineType,
    required String zone,
    required String status,
    required double temperature,
    required double nominalTemp,
    required double maxTemp,
    required double vibration,
    required double nominalVibration,
    required double maxVibration,
    required double loadPercent,
    required double energyKw,
    required double healthScore,
    required double riskScore,
    required double processingCapacity,
    required double currentCapacity,
    required int queueLength,
    String? currentJobId,
    required double downtimeMinutes,
    String? backupForCode,
    required double posX,
    required double posY,
    String? activeFaultType,
    String? anomalyReason,
    required double ewmaTemp,
    required double ewmaVibration,
    required double wearFactor,
    DateTime? lastMaintenanceAt,
    required DateTime updatedAt,
  }) = _MachineImpl;

  factory Machine.fromJson(Map<String, dynamic> jsonSerialization) {
    return Machine(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      machineCode: jsonSerialization['machineCode'] as String,
      name: jsonSerialization['name'] as String,
      machineType: jsonSerialization['machineType'] as String,
      zone: jsonSerialization['zone'] as String,
      status: jsonSerialization['status'] as String,
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      nominalTemp: (jsonSerialization['nominalTemp'] as num).toDouble(),
      maxTemp: (jsonSerialization['maxTemp'] as num).toDouble(),
      vibration: (jsonSerialization['vibration'] as num).toDouble(),
      nominalVibration: (jsonSerialization['nominalVibration'] as num)
          .toDouble(),
      maxVibration: (jsonSerialization['maxVibration'] as num).toDouble(),
      loadPercent: (jsonSerialization['loadPercent'] as num).toDouble(),
      energyKw: (jsonSerialization['energyKw'] as num).toDouble(),
      healthScore: (jsonSerialization['healthScore'] as num).toDouble(),
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      processingCapacity: (jsonSerialization['processingCapacity'] as num)
          .toDouble(),
      currentCapacity: (jsonSerialization['currentCapacity'] as num).toDouble(),
      queueLength: jsonSerialization['queueLength'] as int,
      currentJobId: jsonSerialization['currentJobId'] as String?,
      downtimeMinutes: (jsonSerialization['downtimeMinutes'] as num).toDouble(),
      backupForCode: jsonSerialization['backupForCode'] as String?,
      posX: (jsonSerialization['posX'] as num).toDouble(),
      posY: (jsonSerialization['posY'] as num).toDouble(),
      activeFaultType: jsonSerialization['activeFaultType'] as String?,
      anomalyReason: jsonSerialization['anomalyReason'] as String?,
      ewmaTemp: (jsonSerialization['ewmaTemp'] as num).toDouble(),
      ewmaVibration: (jsonSerialization['ewmaVibration'] as num).toDouble(),
      wearFactor: (jsonSerialization['wearFactor'] as num).toDouble(),
      lastMaintenanceAt: jsonSerialization['lastMaintenanceAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastMaintenanceAt'],
            ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MachineTable();

  static const db = MachineRepository._();

  @override
  int? id;

  int factoryId;

  String machineCode;

  String name;

  String machineType;

  String zone;

  String status;

  double temperature;

  double nominalTemp;

  double maxTemp;

  double vibration;

  double nominalVibration;

  double maxVibration;

  double loadPercent;

  double energyKw;

  double healthScore;

  double riskScore;

  double processingCapacity;

  double currentCapacity;

  int queueLength;

  String? currentJobId;

  double downtimeMinutes;

  String? backupForCode;

  double posX;

  double posY;

  String? activeFaultType;

  String? anomalyReason;

  double ewmaTemp;

  double ewmaVibration;

  double wearFactor;

  DateTime? lastMaintenanceAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Machine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Machine copyWith({
    int? id,
    int? factoryId,
    String? machineCode,
    String? name,
    String? machineType,
    String? zone,
    String? status,
    double? temperature,
    double? nominalTemp,
    double? maxTemp,
    double? vibration,
    double? nominalVibration,
    double? maxVibration,
    double? loadPercent,
    double? energyKw,
    double? healthScore,
    double? riskScore,
    double? processingCapacity,
    double? currentCapacity,
    int? queueLength,
    String? currentJobId,
    double? downtimeMinutes,
    String? backupForCode,
    double? posX,
    double? posY,
    String? activeFaultType,
    String? anomalyReason,
    double? ewmaTemp,
    double? ewmaVibration,
    double? wearFactor,
    DateTime? lastMaintenanceAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Machine',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'machineCode': machineCode,
      'name': name,
      'machineType': machineType,
      'zone': zone,
      'status': status,
      'temperature': temperature,
      'nominalTemp': nominalTemp,
      'maxTemp': maxTemp,
      'vibration': vibration,
      'nominalVibration': nominalVibration,
      'maxVibration': maxVibration,
      'loadPercent': loadPercent,
      'energyKw': energyKw,
      'healthScore': healthScore,
      'riskScore': riskScore,
      'processingCapacity': processingCapacity,
      'currentCapacity': currentCapacity,
      'queueLength': queueLength,
      if (currentJobId != null) 'currentJobId': currentJobId,
      'downtimeMinutes': downtimeMinutes,
      if (backupForCode != null) 'backupForCode': backupForCode,
      'posX': posX,
      'posY': posY,
      if (activeFaultType != null) 'activeFaultType': activeFaultType,
      if (anomalyReason != null) 'anomalyReason': anomalyReason,
      'ewmaTemp': ewmaTemp,
      'ewmaVibration': ewmaVibration,
      'wearFactor': wearFactor,
      if (lastMaintenanceAt != null)
        'lastMaintenanceAt': lastMaintenanceAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Machine',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'machineCode': machineCode,
      'name': name,
      'machineType': machineType,
      'zone': zone,
      'status': status,
      'temperature': temperature,
      'nominalTemp': nominalTemp,
      'maxTemp': maxTemp,
      'vibration': vibration,
      'nominalVibration': nominalVibration,
      'maxVibration': maxVibration,
      'loadPercent': loadPercent,
      'energyKw': energyKw,
      'healthScore': healthScore,
      'riskScore': riskScore,
      'processingCapacity': processingCapacity,
      'currentCapacity': currentCapacity,
      'queueLength': queueLength,
      if (currentJobId != null) 'currentJobId': currentJobId,
      'downtimeMinutes': downtimeMinutes,
      if (backupForCode != null) 'backupForCode': backupForCode,
      'posX': posX,
      'posY': posY,
      if (activeFaultType != null) 'activeFaultType': activeFaultType,
      if (anomalyReason != null) 'anomalyReason': anomalyReason,
      'ewmaTemp': ewmaTemp,
      'ewmaVibration': ewmaVibration,
      'wearFactor': wearFactor,
      if (lastMaintenanceAt != null)
        'lastMaintenanceAt': lastMaintenanceAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MachineInclude include() {
    return MachineInclude._();
  }

  static MachineIncludeList includeList({
    _is.WhereExpressionBuilder<MachineTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    MachineInclude? include,
  }) {
    return MachineIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MachineImpl extends Machine {
  _MachineImpl({
    int? id,
    required int factoryId,
    required String machineCode,
    required String name,
    required String machineType,
    required String zone,
    required String status,
    required double temperature,
    required double nominalTemp,
    required double maxTemp,
    required double vibration,
    required double nominalVibration,
    required double maxVibration,
    required double loadPercent,
    required double energyKw,
    required double healthScore,
    required double riskScore,
    required double processingCapacity,
    required double currentCapacity,
    required int queueLength,
    String? currentJobId,
    required double downtimeMinutes,
    String? backupForCode,
    required double posX,
    required double posY,
    String? activeFaultType,
    String? anomalyReason,
    required double ewmaTemp,
    required double ewmaVibration,
    required double wearFactor,
    DateTime? lastMaintenanceAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         machineCode: machineCode,
         name: name,
         machineType: machineType,
         zone: zone,
         status: status,
         temperature: temperature,
         nominalTemp: nominalTemp,
         maxTemp: maxTemp,
         vibration: vibration,
         nominalVibration: nominalVibration,
         maxVibration: maxVibration,
         loadPercent: loadPercent,
         energyKw: energyKw,
         healthScore: healthScore,
         riskScore: riskScore,
         processingCapacity: processingCapacity,
         currentCapacity: currentCapacity,
         queueLength: queueLength,
         currentJobId: currentJobId,
         downtimeMinutes: downtimeMinutes,
         backupForCode: backupForCode,
         posX: posX,
         posY: posY,
         activeFaultType: activeFaultType,
         anomalyReason: anomalyReason,
         ewmaTemp: ewmaTemp,
         ewmaVibration: ewmaVibration,
         wearFactor: wearFactor,
         lastMaintenanceAt: lastMaintenanceAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Machine]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Machine copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? machineCode,
    String? name,
    String? machineType,
    String? zone,
    String? status,
    double? temperature,
    double? nominalTemp,
    double? maxTemp,
    double? vibration,
    double? nominalVibration,
    double? maxVibration,
    double? loadPercent,
    double? energyKw,
    double? healthScore,
    double? riskScore,
    double? processingCapacity,
    double? currentCapacity,
    int? queueLength,
    Object? currentJobId = _Undefined,
    double? downtimeMinutes,
    Object? backupForCode = _Undefined,
    double? posX,
    double? posY,
    Object? activeFaultType = _Undefined,
    Object? anomalyReason = _Undefined,
    double? ewmaTemp,
    double? ewmaVibration,
    double? wearFactor,
    DateTime? lastMaintenanceAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return Machine(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      machineCode: machineCode ?? this.machineCode,
      name: name ?? this.name,
      machineType: machineType ?? this.machineType,
      zone: zone ?? this.zone,
      status: status ?? this.status,
      temperature: temperature ?? this.temperature,
      nominalTemp: nominalTemp ?? this.nominalTemp,
      maxTemp: maxTemp ?? this.maxTemp,
      vibration: vibration ?? this.vibration,
      nominalVibration: nominalVibration ?? this.nominalVibration,
      maxVibration: maxVibration ?? this.maxVibration,
      loadPercent: loadPercent ?? this.loadPercent,
      energyKw: energyKw ?? this.energyKw,
      healthScore: healthScore ?? this.healthScore,
      riskScore: riskScore ?? this.riskScore,
      processingCapacity: processingCapacity ?? this.processingCapacity,
      currentCapacity: currentCapacity ?? this.currentCapacity,
      queueLength: queueLength ?? this.queueLength,
      currentJobId: currentJobId is String? ? currentJobId : this.currentJobId,
      downtimeMinutes: downtimeMinutes ?? this.downtimeMinutes,
      backupForCode: backupForCode is String?
          ? backupForCode
          : this.backupForCode,
      posX: posX ?? this.posX,
      posY: posY ?? this.posY,
      activeFaultType: activeFaultType is String?
          ? activeFaultType
          : this.activeFaultType,
      anomalyReason: anomalyReason is String?
          ? anomalyReason
          : this.anomalyReason,
      ewmaTemp: ewmaTemp ?? this.ewmaTemp,
      ewmaVibration: ewmaVibration ?? this.ewmaVibration,
      wearFactor: wearFactor ?? this.wearFactor,
      lastMaintenanceAt: lastMaintenanceAt is _is.UndefinedSentinel
          ? this.lastMaintenanceAt
          : lastMaintenanceAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MachineUpdateTable extends _is.UpdateTable<MachineTable> {
  MachineUpdateTable(super.table);

  _is.ColumnValue<int, int> factoryId(int value) => _is.ColumnValue(
    table.factoryId,
    value,
  );

  _is.ColumnValue<String, String> machineCode(String value) => _is.ColumnValue(
    table.machineCode,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> machineType(String value) => _is.ColumnValue(
    table.machineType,
    value,
  );

  _is.ColumnValue<String, String> zone(String value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> temperature(double value) => _is.ColumnValue(
    table.temperature,
    value,
  );

  _is.ColumnValue<double, double> nominalTemp(double value) => _is.ColumnValue(
    table.nominalTemp,
    value,
  );

  _is.ColumnValue<double, double> maxTemp(double value) => _is.ColumnValue(
    table.maxTemp,
    value,
  );

  _is.ColumnValue<double, double> vibration(double value) => _is.ColumnValue(
    table.vibration,
    value,
  );

  _is.ColumnValue<double, double> nominalVibration(double value) =>
      _is.ColumnValue(
        table.nominalVibration,
        value,
      );

  _is.ColumnValue<double, double> maxVibration(double value) => _is.ColumnValue(
    table.maxVibration,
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

  _is.ColumnValue<double, double> processingCapacity(double value) =>
      _is.ColumnValue(
        table.processingCapacity,
        value,
      );

  _is.ColumnValue<double, double> currentCapacity(double value) =>
      _is.ColumnValue(
        table.currentCapacity,
        value,
      );

  _is.ColumnValue<int, int> queueLength(int value) => _is.ColumnValue(
    table.queueLength,
    value,
  );

  _is.ColumnValue<String, String> currentJobId(String? value) =>
      _is.ColumnValue(
        table.currentJobId,
        value,
      );

  _is.ColumnValue<double, double> downtimeMinutes(double value) =>
      _is.ColumnValue(
        table.downtimeMinutes,
        value,
      );

  _is.ColumnValue<String, String> backupForCode(String? value) =>
      _is.ColumnValue(
        table.backupForCode,
        value,
      );

  _is.ColumnValue<double, double> posX(double value) => _is.ColumnValue(
    table.posX,
    value,
  );

  _is.ColumnValue<double, double> posY(double value) => _is.ColumnValue(
    table.posY,
    value,
  );

  _is.ColumnValue<String, String> activeFaultType(String? value) =>
      _is.ColumnValue(
        table.activeFaultType,
        value,
      );

  _is.ColumnValue<String, String> anomalyReason(String? value) =>
      _is.ColumnValue(
        table.anomalyReason,
        value,
      );

  _is.ColumnValue<double, double> ewmaTemp(double value) => _is.ColumnValue(
    table.ewmaTemp,
    value,
  );

  _is.ColumnValue<double, double> ewmaVibration(double value) =>
      _is.ColumnValue(
        table.ewmaVibration,
        value,
      );

  _is.ColumnValue<double, double> wearFactor(double value) => _is.ColumnValue(
    table.wearFactor,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastMaintenanceAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastMaintenanceAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class MachineTable extends _is.Table<int?> {
  MachineTable({super.tableRelation}) : super(tableName: 'machine') {
    updateTable = MachineUpdateTable(this);
    factoryId = _is.ColumnInt(
      'factoryId',
      this,
    );
    machineCode = _is.ColumnString(
      'machineCode',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    machineType = _is.ColumnString(
      'machineType',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    temperature = _is.ColumnDouble(
      'temperature',
      this,
    );
    nominalTemp = _is.ColumnDouble(
      'nominalTemp',
      this,
    );
    maxTemp = _is.ColumnDouble(
      'maxTemp',
      this,
    );
    vibration = _is.ColumnDouble(
      'vibration',
      this,
    );
    nominalVibration = _is.ColumnDouble(
      'nominalVibration',
      this,
    );
    maxVibration = _is.ColumnDouble(
      'maxVibration',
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
    processingCapacity = _is.ColumnDouble(
      'processingCapacity',
      this,
    );
    currentCapacity = _is.ColumnDouble(
      'currentCapacity',
      this,
    );
    queueLength = _is.ColumnInt(
      'queueLength',
      this,
    );
    currentJobId = _is.ColumnString(
      'currentJobId',
      this,
    );
    downtimeMinutes = _is.ColumnDouble(
      'downtimeMinutes',
      this,
    );
    backupForCode = _is.ColumnString(
      'backupForCode',
      this,
    );
    posX = _is.ColumnDouble(
      'posX',
      this,
    );
    posY = _is.ColumnDouble(
      'posY',
      this,
    );
    activeFaultType = _is.ColumnString(
      'activeFaultType',
      this,
    );
    anomalyReason = _is.ColumnString(
      'anomalyReason',
      this,
    );
    ewmaTemp = _is.ColumnDouble(
      'ewmaTemp',
      this,
    );
    ewmaVibration = _is.ColumnDouble(
      'ewmaVibration',
      this,
    );
    wearFactor = _is.ColumnDouble(
      'wearFactor',
      this,
    );
    lastMaintenanceAt = _is.ColumnDateTime(
      'lastMaintenanceAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final MachineUpdateTable updateTable;

  late final _is.ColumnInt factoryId;

  late final _is.ColumnString machineCode;

  late final _is.ColumnString name;

  late final _is.ColumnString machineType;

  late final _is.ColumnString zone;

  late final _is.ColumnString status;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnDouble nominalTemp;

  late final _is.ColumnDouble maxTemp;

  late final _is.ColumnDouble vibration;

  late final _is.ColumnDouble nominalVibration;

  late final _is.ColumnDouble maxVibration;

  late final _is.ColumnDouble loadPercent;

  late final _is.ColumnDouble energyKw;

  late final _is.ColumnDouble healthScore;

  late final _is.ColumnDouble riskScore;

  late final _is.ColumnDouble processingCapacity;

  late final _is.ColumnDouble currentCapacity;

  late final _is.ColumnInt queueLength;

  late final _is.ColumnString currentJobId;

  late final _is.ColumnDouble downtimeMinutes;

  late final _is.ColumnString backupForCode;

  late final _is.ColumnDouble posX;

  late final _is.ColumnDouble posY;

  late final _is.ColumnString activeFaultType;

  late final _is.ColumnString anomalyReason;

  late final _is.ColumnDouble ewmaTemp;

  late final _is.ColumnDouble ewmaVibration;

  late final _is.ColumnDouble wearFactor;

  late final _is.ColumnDateTime lastMaintenanceAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    factoryId,
    machineCode,
    name,
    machineType,
    zone,
    status,
    temperature,
    nominalTemp,
    maxTemp,
    vibration,
    nominalVibration,
    maxVibration,
    loadPercent,
    energyKw,
    healthScore,
    riskScore,
    processingCapacity,
    currentCapacity,
    queueLength,
    currentJobId,
    downtimeMinutes,
    backupForCode,
    posX,
    posY,
    activeFaultType,
    anomalyReason,
    ewmaTemp,
    ewmaVibration,
    wearFactor,
    lastMaintenanceAt,
    updatedAt,
  ];
}

class MachineInclude extends _is.IncludeObject {
  MachineInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Machine.t;
}

class MachineIncludeList extends _is.IncludeList {
  MachineIncludeList._({
    _is.WhereExpressionBuilder<MachineTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Machine.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Machine.t;
}

class MachineRepository {
  const MachineRepository._();

  /// Returns a list of [Machine]s matching the given query parameters.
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
  Future<List<Machine>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Machine>(
      where: where?.call(Machine.t),
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Machine]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Machine.t`.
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
  _ida.Stream<List<Machine>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Machine>(
      where: where?.call(Machine.t),
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Machine] matching the given query parameters.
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
  Future<Machine?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineTable>? where,
    int? offset,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Machine>(
      where: where?.call(Machine.t),
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Machine] by its [id] or null if no such row exists.
  Future<Machine?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Machine>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Machine]s in the list and returns the inserted rows.
  ///
  /// The returned [Machine]s will have their `id` fields set.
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
  Future<List<Machine>> insert(
    _is.DatabaseSession session,
    List<Machine> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Machine>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Machine] and returns the inserted row.
  ///
  /// The returned [Machine] will have its `id` field set.
  Future<Machine> insertRow(
    _is.DatabaseSession session,
    Machine row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Machine>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Machine]s in the list and returns the resulting rows.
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
  /// The returned [Machine]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Machine>> upsert(
    _is.DatabaseSession session,
    List<Machine> rows, {
    required _is.ColumnSelections<MachineTable> conflictColumns,
    _is.ColumnSelections<MachineTable>? updateColumns,
    _is.WhereExpressionBuilder<MachineTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Machine>(
      rows,
      conflictColumns: conflictColumns(Machine.t),
      updateColumns: updateColumns?.call(Machine.t),
      updateWhere: updateWhere?.call(Machine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Machine] and returns the resulting row.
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
  /// The returned [Machine] will have its `id` field set.
  Future<Machine?> upsertRow(
    _is.DatabaseSession session,
    Machine row, {
    required _is.ColumnSelections<MachineTable> conflictColumns,
    _is.ColumnSelections<MachineTable>? updateColumns,
    _is.WhereExpressionBuilder<MachineTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Machine>(
      row,
      conflictColumns: conflictColumns(Machine.t),
      updateColumns: updateColumns?.call(Machine.t),
      updateWhere: updateWhere?.call(Machine.t),
      transaction: transaction,
    );
  }

  /// Updates all [Machine]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Machine>> update(
    _is.DatabaseSession session,
    List<Machine> rows, {
    _is.ColumnSelections<MachineTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Machine>(
      rows,
      columns: columns?.call(Machine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Machine]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Machine> updateRow(
    _is.DatabaseSession session,
    Machine row, {
    _is.ColumnSelections<MachineTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Machine>(
      row,
      columns: columns?.call(Machine.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Machine] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Machine?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MachineUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Machine>(
      id,
      columnValues: columnValues(Machine.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Machine]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Machine>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MachineUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MachineTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Machine>(
      columnValues: columnValues(Machine.t.updateTable),
      where: where(Machine.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Machine]s in the list and returns the deleted rows.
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
  Future<List<Machine>> delete(
    _is.DatabaseSession session,
    List<Machine> rows, {
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Machine>(
      rows,
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Machine].
  Future<Machine> deleteRow(
    _is.DatabaseSession session,
    Machine row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Machine>(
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
  Future<List<Machine>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MachineTable> where,
    _is.OrderByBuilder<MachineTable>? orderBy,
    _is.OrderByListBuilder<MachineTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Machine>(
      where: where(Machine.t),
      orderBy: orderBy?.call(Machine.t),
      orderByList: orderByList?.call(Machine.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MachineTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Machine>(
      where: where?.call(Machine.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Machine] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MachineTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Machine>(
      where: where(Machine.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
