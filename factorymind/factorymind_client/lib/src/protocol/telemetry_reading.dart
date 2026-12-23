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

abstract class TelemetryReading
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isAnomaly: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAnomaly'],
      ),
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
