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

abstract class WorkoutSyncCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkoutSyncCommand._({
    required this.operationId,
    required this.workoutId,
    required this.baseRevision,
    required this.kind,
    this.payload,
  });

  factory WorkoutSyncCommand({
    required _isc.UuidValue operationId,
    required _isc.UuidValue workoutId,
    required int baseRevision,
    required String kind,
    String? payload,
  }) = _WorkoutSyncCommandImpl;

  factory WorkoutSyncCommand.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutSyncCommand(
      operationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['operationId'],
      ),
      workoutId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['workoutId'],
      ),
      baseRevision: jsonSerialization['baseRevision'] as int,
      kind: jsonSerialization['kind'] as String,
      payload: jsonSerialization['payload'] as String?,
    );
  }

  _isc.UuidValue operationId;

  _isc.UuidValue workoutId;

  int baseRevision;

  String kind;

  String? payload;

  /// Returns a shallow copy of this [WorkoutSyncCommand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkoutSyncCommand copyWith({
    _isc.UuidValue? operationId,
    _isc.UuidValue? workoutId,
    int? baseRevision,
    String? kind,
    String? payload,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutSyncCommand',
      'operationId': operationId.toJson(),
      'workoutId': workoutId.toJson(),
      'baseRevision': baseRevision,
      'kind': kind,
      if (payload != null) 'payload': payload,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkoutSyncCommand',
      'operationId': operationId.toJson(),
      'workoutId': workoutId.toJson(),
      'baseRevision': baseRevision,
      'kind': kind,
      if (payload != null) 'payload': payload,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutSyncCommandImpl extends WorkoutSyncCommand {
  _WorkoutSyncCommandImpl({
    required _isc.UuidValue operationId,
    required _isc.UuidValue workoutId,
    required int baseRevision,
    required String kind,
    String? payload,
  }) : super._(
         operationId: operationId,
         workoutId: workoutId,
         baseRevision: baseRevision,
         kind: kind,
         payload: payload,
       );

  /// Returns a shallow copy of this [WorkoutSyncCommand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkoutSyncCommand copyWith({
    _isc.UuidValue? operationId,
    _isc.UuidValue? workoutId,
    int? baseRevision,
    String? kind,
    Object? payload = _Undefined,
  }) {
    return WorkoutSyncCommand(
      operationId: operationId ?? this.operationId,
      workoutId: workoutId ?? this.workoutId,
      baseRevision: baseRevision ?? this.baseRevision,
      kind: kind ?? this.kind,
      payload: payload is String? ? payload : this.payload,
    );
  }
}
