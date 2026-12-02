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

abstract class WorkoutSyncResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkoutSyncResult._({
    required this.operationId,
    required this.code,
    this.revision,
  });

  factory WorkoutSyncResult({
    required _isc.UuidValue operationId,
    required String code,
    int? revision,
  }) = _WorkoutSyncResultImpl;

  factory WorkoutSyncResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutSyncResult(
      operationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['operationId'],
      ),
      code: jsonSerialization['code'] as String,
      revision: jsonSerialization['revision'] as int?,
    );
  }

  _isc.UuidValue operationId;

  String code;

  int? revision;

  /// Returns a shallow copy of this [WorkoutSyncResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkoutSyncResult copyWith({
    _isc.UuidValue? operationId,
    String? code,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutSyncResult',
      'operationId': operationId.toJson(),
      'code': code,
      if (revision != null) 'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkoutSyncResult',
      'operationId': operationId.toJson(),
      'code': code,
      if (revision != null) 'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutSyncResultImpl extends WorkoutSyncResult {
  _WorkoutSyncResultImpl({
    required _isc.UuidValue operationId,
    required String code,
    int? revision,
  }) : super._(operationId: operationId, code: code, revision: revision);

  /// Returns a shallow copy of this [WorkoutSyncResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkoutSyncResult copyWith({
    _isc.UuidValue? operationId,
    String? code,
    Object? revision = _Undefined,
  }) {
    return WorkoutSyncResult(
      operationId: operationId ?? this.operationId,
      code: code ?? this.code,
      revision: revision is int? ? revision : this.revision,
    );
  }
}
