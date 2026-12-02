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

abstract class TeamExecutionState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeamExecutionState._({required this.revision, required this.payload});

  factory TeamExecutionState({required int revision, required String payload}) =
      _TeamExecutionStateImpl;

  factory TeamExecutionState.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeamExecutionState(
      revision: jsonSerialization['revision'] as int,
      payload: jsonSerialization['payload'] as String,
    );
  }

  int revision;

  String payload;

  /// Returns a shallow copy of this [TeamExecutionState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeamExecutionState copyWith({int? revision, String? payload});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeamExecutionState',
      'revision': revision,
      'payload': payload,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeamExecutionState',
      'revision': revision,
      'payload': payload,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeamExecutionStateImpl extends TeamExecutionState {
  _TeamExecutionStateImpl({required int revision, required String payload})
    : super._(revision: revision, payload: payload);

  /// Returns a shallow copy of this [TeamExecutionState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeamExecutionState copyWith({int? revision, String? payload}) {
    return TeamExecutionState(
      revision: revision ?? this.revision,
      payload: payload ?? this.payload,
    );
  }
}
