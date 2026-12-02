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

abstract class ExerciseView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExerciseView._({
    required this.id,
    this.categoryId,
    required this.name,
    required this.instructions,
    required this.equipment,
    this.mediaUrl,
    required this.archived,
    required this.editable,
    required this.revision,
  });

  factory ExerciseView({
    required _isc.UuidValue id,
    _isc.UuidValue? categoryId,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required bool archived,
    required bool editable,
    required int revision,
  }) = _ExerciseViewImpl;

  factory ExerciseView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExerciseView(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      categoryId: jsonSerialization['categoryId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['categoryId'],
            ),
      name: jsonSerialization['name'] as String,
      instructions: jsonSerialization['instructions'] as String,
      equipment: jsonSerialization['equipment'] as String,
      mediaUrl: jsonSerialization['mediaUrl'] as String?,
      archived: _isc.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      editable: _isc.BoolJsonExtension.fromJson(jsonSerialization['editable']),
      revision: jsonSerialization['revision'] as int,
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue? categoryId;

  String name;

  String instructions;

  String equipment;

  String? mediaUrl;

  bool archived;

  bool editable;

  int revision;

  /// Returns a shallow copy of this [ExerciseView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExerciseView copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? categoryId,
    String? name,
    String? instructions,
    String? equipment,
    String? mediaUrl,
    bool? archived,
    bool? editable,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExerciseView',
      'id': id.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      'archived': archived,
      'editable': editable,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExerciseView',
      'id': id.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      'archived': archived,
      'editable': editable,
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExerciseViewImpl extends ExerciseView {
  _ExerciseViewImpl({
    required _isc.UuidValue id,
    _isc.UuidValue? categoryId,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required bool archived,
    required bool editable,
    required int revision,
  }) : super._(
         id: id,
         categoryId: categoryId,
         name: name,
         instructions: instructions,
         equipment: equipment,
         mediaUrl: mediaUrl,
         archived: archived,
         editable: editable,
         revision: revision,
       );

  /// Returns a shallow copy of this [ExerciseView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExerciseView copyWith({
    _isc.UuidValue? id,
    Object? categoryId = _Undefined,
    String? name,
    String? instructions,
    String? equipment,
    Object? mediaUrl = _Undefined,
    bool? archived,
    bool? editable,
    int? revision,
  }) {
    return ExerciseView(
      id: id ?? this.id,
      categoryId: categoryId is _isc.UuidValue? ? categoryId : this.categoryId,
      name: name ?? this.name,
      instructions: instructions ?? this.instructions,
      equipment: equipment ?? this.equipment,
      mediaUrl: mediaUrl is String? ? mediaUrl : this.mediaUrl,
      archived: archived ?? this.archived,
      editable: editable ?? this.editable,
      revision: revision ?? this.revision,
    );
  }
}
