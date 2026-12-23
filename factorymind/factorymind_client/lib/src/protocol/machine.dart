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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Machine
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastMaintenanceAt'],
            ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Machine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? lastMaintenanceAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? lastMaintenanceAt = const _isc.$UndefinedDateTime(),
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
      lastMaintenanceAt: lastMaintenanceAt is _isc.UndefinedSentinel
          ? this.lastMaintenanceAt
          : lastMaintenanceAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
