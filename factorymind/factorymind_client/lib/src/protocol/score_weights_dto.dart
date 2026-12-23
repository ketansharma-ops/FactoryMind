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

abstract class ScoreWeightsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScoreWeightsDto._({
    required this.downtime,
    required this.cost,
    required this.delay,
    required this.throughput,
    required this.quality,
  });

  factory ScoreWeightsDto({
    required double downtime,
    required double cost,
    required double delay,
    required double throughput,
    required double quality,
  }) = _ScoreWeightsDtoImpl;

  factory ScoreWeightsDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScoreWeightsDto(
      downtime: (jsonSerialization['downtime'] as num).toDouble(),
      cost: (jsonSerialization['cost'] as num).toDouble(),
      delay: (jsonSerialization['delay'] as num).toDouble(),
      throughput: (jsonSerialization['throughput'] as num).toDouble(),
      quality: (jsonSerialization['quality'] as num).toDouble(),
    );
  }

  double downtime;

  double cost;

  double delay;

  double throughput;

  double quality;

  /// Returns a shallow copy of this [ScoreWeightsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScoreWeightsDto copyWith({
    double? downtime,
    double? cost,
    double? delay,
    double? throughput,
    double? quality,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScoreWeightsDto',
      'downtime': downtime,
      'cost': cost,
      'delay': delay,
      'throughput': throughput,
      'quality': quality,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScoreWeightsDto',
      'downtime': downtime,
      'cost': cost,
      'delay': delay,
      'throughput': throughput,
      'quality': quality,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ScoreWeightsDtoImpl extends ScoreWeightsDto {
  _ScoreWeightsDtoImpl({
    required double downtime,
    required double cost,
    required double delay,
    required double throughput,
    required double quality,
  }) : super._(
         downtime: downtime,
         cost: cost,
         delay: delay,
         throughput: throughput,
         quality: quality,
       );

  /// Returns a shallow copy of this [ScoreWeightsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScoreWeightsDto copyWith({
    double? downtime,
    double? cost,
    double? delay,
    double? throughput,
    double? quality,
  }) {
    return ScoreWeightsDto(
      downtime: downtime ?? this.downtime,
      cost: cost ?? this.cost,
      delay: delay ?? this.delay,
      throughput: throughput ?? this.throughput,
      quality: quality ?? this.quality,
    );
  }
}
