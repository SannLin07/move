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

abstract class WorkoutPublication
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkoutPublication._({
    required this.id,
    required this.versionId,
    required this.version,
    required this.title,
    required this.archived,
    required this.editable,
  });

  factory WorkoutPublication({
    required _isc.UuidValue id,
    required _isc.UuidValue versionId,
    required int version,
    required String title,
    required bool archived,
    required bool editable,
  }) = _WorkoutPublicationImpl;

  factory WorkoutPublication.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkoutPublication(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      versionId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['versionId'],
      ),
      version: jsonSerialization['version'] as int,
      title: jsonSerialization['title'] as String,
      archived: _isc.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      editable: _isc.BoolJsonExtension.fromJson(jsonSerialization['editable']),
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue versionId;

  int version;

  String title;

  bool archived;

  bool editable;

  /// Returns a shallow copy of this [WorkoutPublication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkoutPublication copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? versionId,
    int? version,
    String? title,
    bool? archived,
    bool? editable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkoutPublication',
      'id': id.toJson(),
      'versionId': versionId.toJson(),
      'version': version,
      'title': title,
      'archived': archived,
      'editable': editable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkoutPublication',
      'id': id.toJson(),
      'versionId': versionId.toJson(),
      'version': version,
      'title': title,
      'archived': archived,
      'editable': editable,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WorkoutPublicationImpl extends WorkoutPublication {
  _WorkoutPublicationImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue versionId,
    required int version,
    required String title,
    required bool archived,
    required bool editable,
  }) : super._(
         id: id,
         versionId: versionId,
         version: version,
         title: title,
         archived: archived,
         editable: editable,
       );

  /// Returns a shallow copy of this [WorkoutPublication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkoutPublication copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? versionId,
    int? version,
    String? title,
    bool? archived,
    bool? editable,
  }) {
    return WorkoutPublication(
      id: id ?? this.id,
      versionId: versionId ?? this.versionId,
      version: version ?? this.version,
      title: title ?? this.title,
      archived: archived ?? this.archived,
      editable: editable ?? this.editable,
    );
  }
}
