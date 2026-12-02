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
import '../team_workouts/prescription_view.dart' as _ia4cnjmp;

abstract class TemplateRevision
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TemplateRevision._({
    required this.id,
    required this.version,
    required this.title,
    required this.notes,
    required this.publishedAt,
    required this.exercises,
  });

  factory TemplateRevision({
    required _is.UuidValue id,
    required int version,
    required String title,
    required String notes,
    required DateTime publishedAt,
    required List<_ia4cnjmp.PrescriptionView> exercises,
  }) = _TemplateRevisionImpl;

  factory TemplateRevision.fromJson(Map<String, dynamic> jsonSerialization) {
    return TemplateRevision(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      version: jsonSerialization['version'] as int,
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String,
      publishedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['publishedAt'],
      ),
      exercises: _iv4acuym.Protocol()
          .deserialize<List<_ia4cnjmp.PrescriptionView>>(
            jsonSerialization['exercises'],
          ),
    );
  }

  _is.UuidValue id;

  int version;

  String title;

  String notes;

  DateTime publishedAt;

  List<_ia4cnjmp.PrescriptionView> exercises;

  /// Returns a shallow copy of this [TemplateRevision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TemplateRevision copyWith({
    _is.UuidValue? id,
    int? version,
    String? title,
    String? notes,
    DateTime? publishedAt,
    List<_ia4cnjmp.PrescriptionView>? exercises,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TemplateRevision',
      'id': id.toJson(),
      'version': version,
      'title': title,
      'notes': notes,
      'publishedAt': publishedAt.toJson(),
      'exercises': exercises.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TemplateRevision',
      'id': id.toJson(),
      'version': version,
      'title': title,
      'notes': notes,
      'publishedAt': publishedAt.toJson(),
      'exercises': exercises.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TemplateRevisionImpl extends TemplateRevision {
  _TemplateRevisionImpl({
    required _is.UuidValue id,
    required int version,
    required String title,
    required String notes,
    required DateTime publishedAt,
    required List<_ia4cnjmp.PrescriptionView> exercises,
  }) : super._(
         id: id,
         version: version,
         title: title,
         notes: notes,
         publishedAt: publishedAt,
         exercises: exercises,
       );

  /// Returns a shallow copy of this [TemplateRevision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TemplateRevision copyWith({
    _is.UuidValue? id,
    int? version,
    String? title,
    String? notes,
    DateTime? publishedAt,
    List<_ia4cnjmp.PrescriptionView>? exercises,
  }) {
    return TemplateRevision(
      id: id ?? this.id,
      version: version ?? this.version,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      publishedAt: publishedAt ?? this.publishedAt,
      exercises:
          exercises ?? this.exercises.map((e0) => e0.copyWith()).toList(),
    );
  }
}
