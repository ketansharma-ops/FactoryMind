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

abstract class SimulationMetric
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SimulationMetric._({
    this.id,
    required this.factoryId,
    required this.runCode,
    required this.metricKey,
    required this.metricLabel,
    required this.value,
    required this.unit,
    this.baselineValue,
  });

  factory SimulationMetric({
    int? id,
    required int factoryId,
    required String runCode,
    required String metricKey,
    required String metricLabel,
    required double value,
    required String unit,
    double? baselineValue,
  }) = _SimulationMetricImpl;

  factory SimulationMetric.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimulationMetric(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      runCode: jsonSerialization['runCode'] as String,
      metricKey: jsonSerialization['metricKey'] as String,
      metricLabel: jsonSerialization['metricLabel'] as String,
      value: (jsonSerialization['value'] as num).toDouble(),
      unit: jsonSerialization['unit'] as String,
      baselineValue: (jsonSerialization['baselineValue'] as num?)?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String runCode;

  String metricKey;

  String metricLabel;

  double value;

  String unit;

  double? baselineValue;

  /// Returns a shallow copy of this [SimulationMetric]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SimulationMetric copyWith({
    int? id,
    int? factoryId,
    String? runCode,
    String? metricKey,
    String? metricLabel,
    double? value,
    String? unit,
    double? baselineValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimulationMetric',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'runCode': runCode,
      'metricKey': metricKey,
      'metricLabel': metricLabel,
      'value': value,
      'unit': unit,
      if (baselineValue != null) 'baselineValue': baselineValue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimulationMetric',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'runCode': runCode,
      'metricKey': metricKey,
      'metricLabel': metricLabel,
      'value': value,
      'unit': unit,
      if (baselineValue != null) 'baselineValue': baselineValue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimulationMetricImpl extends SimulationMetric {
  _SimulationMetricImpl({
    int? id,
    required int factoryId,
    required String runCode,
    required String metricKey,
    required String metricLabel,
    required double value,
    required String unit,
    double? baselineValue,
  }) : super._(
         id: id,
         factoryId: factoryId,
         runCode: runCode,
         metricKey: metricKey,
         metricLabel: metricLabel,
         value: value,
         unit: unit,
         baselineValue: baselineValue,
       );

  /// Returns a shallow copy of this [SimulationMetric]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SimulationMetric copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? runCode,
    String? metricKey,
    String? metricLabel,
    double? value,
    String? unit,
    Object? baselineValue = _Undefined,
  }) {
    return SimulationMetric(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      runCode: runCode ?? this.runCode,
      metricKey: metricKey ?? this.metricKey,
      metricLabel: metricLabel ?? this.metricLabel,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      baselineValue: baselineValue is double?
          ? baselineValue
          : this.baselineValue,
    );
  }
}
