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
import 'package:serverpod/serverpod.dart' as _is;

abstract class ExerciseCategoryView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ExerciseCategoryView._({
    required this.id,
    required this.name,
    required this.archived,
    required this.revision,
  });

  factory ExerciseCategoryView({
    required _is.UuidValue id,
    required String name,
    required bool archived,
    required int revision,
  }) = _ExerciseCategoryViewImpl;

  factory ExerciseCategoryView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExerciseCategoryView(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      archived: _is.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      revision: jsonSerialization['revision'] as int,
    );
  }

  _is.UuidValue id;

  String name;

  bool archived;

  int revision;

  /// Returns a shallow copy of this [ExerciseCategoryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExerciseCategoryView copyWith({
    _is.UuidValue? id,
    String? name,
    bool? archived,
    int? revision,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExerciseCategoryView',
      'id': id.toJson(),
      'name': name,
      'archived': archived,
      'revision': revision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExerciseCategoryView',
      'id': id.toJson(),
      'name': name,
      'archived': archived,
      'revision': revision,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ExerciseCategoryViewImpl extends ExerciseCategoryView {
  _ExerciseCategoryViewImpl({
    required _is.UuidValue id,
    required String name,
    required bool archived,
    required int revision,
  }) : super._(id: id, name: name, archived: archived, revision: revision);

  /// Returns a shallow copy of this [ExerciseCategoryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExerciseCategoryView copyWith({
    _is.UuidValue? id,
    String? name,
    bool? archived,
    int? revision,
  }) {
    return ExerciseCategoryView(
      id: id ?? this.id,
      name: name ?? this.name,
      archived: archived ?? this.archived,
      revision: revision ?? this.revision,
    );
  }
}
