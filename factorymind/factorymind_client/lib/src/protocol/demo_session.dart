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

abstract class DemoSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoSession._({
    this.id,
    required this.tokenHash,
    required this.displayLabel,
    required this.factoryId,
    required this.activeRole,
    required this.aiMode,
    required this.llmProvider,
    required this.createdAt,
    required this.lastActiveAt,
  });

  factory DemoSession({
    int? id,
    required String tokenHash,
    required String displayLabel,
    required int factoryId,
    required String activeRole,
    required String aiMode,
    required String llmProvider,
    required DateTime createdAt,
    required DateTime lastActiveAt,
  }) = _DemoSessionImpl;

  factory DemoSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoSession(
      id: jsonSerialization['id'] as int?,
      tokenHash: jsonSerialization['tokenHash'] as String,
      displayLabel: jsonSerialization['displayLabel'] as String,
      factoryId: jsonSerialization['factoryId'] as int,
      activeRole: jsonSerialization['activeRole'] as String,
      aiMode: jsonSerialization['aiMode'] as String,
      llmProvider: jsonSerialization['llmProvider'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      lastActiveAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastActiveAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String tokenHash;

  String displayLabel;

  int factoryId;

  String activeRole;

  String aiMode;

  String llmProvider;

  DateTime createdAt;

  DateTime lastActiveAt;

  /// Returns a shallow copy of this [DemoSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoSession copyWith({
    int? id,
    String? tokenHash,
    String? displayLabel,
    int? factoryId,
    String? activeRole,
    String? aiMode,
    String? llmProvider,
    DateTime? createdAt,
    DateTime? lastActiveAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'displayLabel': displayLabel,
      'factoryId': factoryId,
      'activeRole': activeRole,
      'aiMode': aiMode,
      'llmProvider': llmProvider,
      'createdAt': createdAt.toJson(),
      'lastActiveAt': lastActiveAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'displayLabel': displayLabel,
      'factoryId': factoryId,
      'activeRole': activeRole,
      'aiMode': aiMode,
      'llmProvider': llmProvider,
      'createdAt': createdAt.toJson(),
      'lastActiveAt': lastActiveAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DemoSessionImpl extends DemoSession {
  _DemoSessionImpl({
    int? id,
    required String tokenHash,
    required String displayLabel,
    required int factoryId,
    required String activeRole,
    required String aiMode,
    required String llmProvider,
    required DateTime createdAt,
    required DateTime lastActiveAt,
  }) : super._(
         id: id,
         tokenHash: tokenHash,
         displayLabel: displayLabel,
         factoryId: factoryId,
         activeRole: activeRole,
         aiMode: aiMode,
         llmProvider: llmProvider,
         createdAt: createdAt,
         lastActiveAt: lastActiveAt,
       );

  /// Returns a shallow copy of this [DemoSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoSession copyWith({
    Object? id = _Undefined,
    String? tokenHash,
    String? displayLabel,
    int? factoryId,
    String? activeRole,
    String? aiMode,
    String? llmProvider,
    DateTime? createdAt,
    DateTime? lastActiveAt,
  }) {
    return DemoSession(
      id: id is int? ? id : this.id,
      tokenHash: tokenHash ?? this.tokenHash,
      displayLabel: displayLabel ?? this.displayLabel,
      factoryId: factoryId ?? this.factoryId,
      activeRole: activeRole ?? this.activeRole,
      aiMode: aiMode ?? this.aiMode,
      llmProvider: llmProvider ?? this.llmProvider,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }
}
