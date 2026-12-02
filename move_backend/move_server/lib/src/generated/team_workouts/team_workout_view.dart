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

abstract class TeamWorkoutView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TeamWorkoutView._({
    required this.id,
    required this.memberId,
    this.programId,
    required this.title,
    required this.day,
    required this.planningTimezone,
    required this.status,
    required this.revision,
    required this.editable,
    this.exercises,
  });

  factory TeamWorkoutView({
    required _is.UuidValue id,
    required _is.UuidValue memberId,
    _is.UuidValue? programId,
    required String title,
    required String day,
    required String planningTimezone,
    required String status,
    required int revision,
    required bool editable,
    List<_ia4cnjmp.PrescriptionView>? exercises,
  }) = _TeamWorkoutViewImpl;

  factory TeamWorkoutView.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeamWorkoutView(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      memberId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberId'],
      ),
      programId: jsonSerialization['programId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['programId']),
      title: jsonSerialization['title'] as String,
      day: jsonSerialization['day'] as String,
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      status: jsonSerialization['status'] as String,
      revision: jsonSerialization['revision'] as int,
      editable: _is.BoolJsonExtension.fromJson(jsonSerialization['editable']),
      exercises: jsonSerialization['exercises'] == null
          ? null
          : _iv4acuym.Protocol().deserialize<List<_ia4cnjmp.PrescriptionView>>(
              jsonSerialization['exercises'],
            ),
    );
  }

  _is.UuidValue id;

  _is.UuidValue memberId;

  _is.UuidValue? programId;

  String title;

  String day;

  String planningTimezone;

  String status;

  int revision;

  bool editable;

  List<_ia4cnjmp.PrescriptionView>? exercises;

  /// Returns a shallow copy of this [TeamWorkoutView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TeamWorkoutView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? memberId,
    _is.UuidValue? programId,
    String? title,
    String? day,
    String? planningTimezone,
    String? status,
    int? revision,
    bool? editable,
    List<_ia4cnjmp.PrescriptionView>? exercises,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeamWorkoutView',
      'id': id.toJson(),
      'memberId': memberId.toJson(),
      if (programId != null) 'programId': programId?.toJson(),
      'title': title,
      'day': day,
      'planningTimezone': planningTimezone,
      'status': status,
      'revision': revision,
      'editable': editable,
      if (exercises != null)
        'exercises': exercises?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeamWorkoutView',
      'id': id.toJson(),
      'memberId': memberId.toJson(),
      if (programId != null) 'programId': programId?.toJson(),
      'title': title,
      'day': day,
      'planningTimezone': planningTimezone,
      'status': status,
      'revision': revision,
      'editable': editable,
      if (exercises != null)
        'exercises': exercises?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeamWorkoutViewImpl extends TeamWorkoutView {
  _TeamWorkoutViewImpl({
    required _is.UuidValue id,
    required _is.UuidValue memberId,
    _is.UuidValue? programId,
    required String title,
    required String day,
    required String planningTimezone,
    required String status,
    required int revision,
    required bool editable,
    List<_ia4cnjmp.PrescriptionView>? exercises,
  }) : super._(
         id: id,
         memberId: memberId,
         programId: programId,
         title: title,
         day: day,
         planningTimezone: planningTimezone,
         status: status,
         revision: revision,
         editable: editable,
         exercises: exercises,
       );

  /// Returns a shallow copy of this [TeamWorkoutView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TeamWorkoutView copyWith({
    _is.UuidValue? id,
    _is.UuidValue? memberId,
    Object? programId = _Undefined,
    String? title,
    String? day,
    String? planningTimezone,
    String? status,
    int? revision,
    bool? editable,
    Object? exercises = _Undefined,
  }) {
    return TeamWorkoutView(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      programId: programId is _is.UuidValue? ? programId : this.programId,
      title: title ?? this.title,
      day: day ?? this.day,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      status: status ?? this.status,
      revision: revision ?? this.revision,
      editable: editable ?? this.editable,
      exercises: exercises is List<_ia4cnjmp.PrescriptionView>?
          ? exercises
          : this.exercises?.map((e0) => e0.copyWith()).toList(),
    );
  }
}
