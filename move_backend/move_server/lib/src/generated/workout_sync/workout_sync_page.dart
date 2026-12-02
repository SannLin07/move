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
import 'package:move_server/src/generated/protocol.dart' as _iv4acuym;
import 'package:serverpod/serverpod.dart' as _is;
import '../workout_sync/workout_sync_change.dart' as _iazvzl7t;

abstract class WorkoutSyncPage
    implements _is.SerializableModel, _is.ProtocolSerialization {
  WorkoutSyncPage._({
    this.cursor,
    required this.hasMore,
    required this.changes,
  });

  factory WorkoutSyncPage({
    _is.UuidValue? cursor,
    required bool hasMore,
    required List<_iazvzl7t.WorkoutSyncChange> changes,
  }) = _WorkoutSyncPageImpl;

  factory WorkoutSyncPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutSyncPage(
      cursor: jsonSerialization['cursor'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['cursor']),
      hasMore: _is.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
      changes: _iv4acuym.Protocol()
          .deserialize<List<_iazvzl7t.WorkoutSyncChange>>(
            jsonSerialization['changes'],
          ),
    );
  }

  _is.UuidValue? cursor;

  bool hasMore;

  List<_iazvzl7t.WorkoutSyncChange> changes;

  /// Returns a shallow copy of this [WorkoutSyncPage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkoutSyncPage copyWith({
    _is.UuidValue? cursor,
    bool? hasMore,
    List<_iazvzl7t.WorkoutSyncChange>? changes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutSyncPage',
      if (cursor != null) 'cursor': cursor?.toJson(),
      'hasMore': hasMore,
      'changes': changes.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkoutSyncPage',
      if (cursor != null) 'cursor': cursor?.toJson(),
      'hasMore': hasMore,
      'changes': changes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkoutSyncPageImpl extends WorkoutSyncPage {
  _WorkoutSyncPageImpl({
    _is.UuidValue? cursor,
    required bool hasMore,
    required List<_iazvzl7t.WorkoutSyncChange> changes,
  }) : super._(cursor: cursor, hasMore: hasMore, changes: changes);

  /// Returns a shallow copy of this [WorkoutSyncPage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkoutSyncPage copyWith({
    Object? cursor = _Undefined,
    bool? hasMore,
    List<_iazvzl7t.WorkoutSyncChange>? changes,
  }) {
    return WorkoutSyncPage(
      cursor: cursor is _is.UuidValue? ? cursor : this.cursor,
      hasMore: hasMore ?? this.hasMore,
      changes: changes ?? this.changes.map((e0) => e0.copyWith()).toList(),
    );
  }
}
