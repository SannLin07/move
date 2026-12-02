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

abstract class WorkoutSyncChange
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkoutSyncChange._({
    required this.workoutId,
    required this.revision,
    this.payload,
  });

  factory WorkoutSyncChange({
    required _isc.UuidValue workoutId,
    required int revision,
    String? payload,
  }) = _WorkoutSyncChangeImpl;

  factory WorkoutSyncChange.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutSyncChange(
      workoutId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['workoutId'],
      ),
      revision: jsonSerialization['revision'] as int,
      payload: jsonSerialization['payload'] as String?,
    );
  }

  _isc.UuidValue workoutId;

  int revision;

  String? payload;

  /// Returns a shallow copy of this [WorkoutSyncChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkoutSyncChange copyWith({
    _isc.UuidValue? workoutId,
    int? revision,
    String? payload,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutSyncChange',
      'workoutId': workoutId.toJson(),
      'revision': revision,
      if (payload != null) 'payload': payload,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkoutSyncChange',
      'workoutId': workoutId.toJson(),
      'revision': revision,
      if (payload != null) 'payload': payload,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutSyncChangeImpl extends WorkoutSyncChange {
  _WorkoutSyncChangeImpl({
    required _isc.UuidValue workoutId,
    required int revision,
    String? payload,
  }) : super._(workoutId: workoutId, revision: revision, payload: payload);

  /// Returns a shallow copy of this [WorkoutSyncChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkoutSyncChange copyWith({
    _isc.UuidValue? workoutId,
    int? revision,
    Object? payload = _Undefined,
  }) {
    return WorkoutSyncChange(
      workoutId: workoutId ?? this.workoutId,
      revision: revision ?? this.revision,
      payload: payload is String? ? payload : this.payload,
    );
  }
}
