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

abstract class ProgramView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProgramView._({
    required this.id,
    required this.planId,
    required this.versionId,
    required this.version,
    required this.latestVersion,
    required this.title,
    required this.memberId,
    required this.startDay,
    required this.planningTimezone,
    required this.revision,
    required this.editable,
  });

  factory ProgramView({
    required _isc.UuidValue id,
    required _isc.UuidValue planId,
    required _isc.UuidValue versionId,
    required int version,
    required int latestVersion,
    required String title,
    required _isc.UuidValue memberId,
    required String startDay,
    required String planningTimezone,
    required int revision,
    required bool editable,
  }) = _ProgramViewImpl;

  factory ProgramView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProgramView(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      planId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['planId']),
      versionId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['versionId'],
      ),
      version: jsonSerialization['version'] as int,
      latestVersion: jsonSerialization['latestVersion'] as int,
      title: jsonSerialization['title'] as String,
      memberId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberId'],
      ),
      startDay: jsonSerialization['startDay'] as String,
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      revision: jsonSerialization['revision'] as int,
      editable: _isc.BoolJsonExtension.fromJson(jsonSerialization['editable']),
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue planId;

  _isc.UuidValue versionId;

  int version;

  int latestVersion;

  String title;

  _isc.UuidValue memberId;

  String startDay;

  String planningTimezone;

  int revision;

  bool editable;

  /// Returns a shallow copy of this [ProgramView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProgramView copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? planId,
    _isc.UuidValue? versionId,
    int? version,
    int? latestVersion,
    String? title,
    _isc.UuidValue? memberId,
    String? startDay,
    String? planningTimezone,
    int? revision,
    bool? editable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProgramView',
      'id': id.toJson(),
      'planId': planId.toJson(),
      'versionId': versionId.toJson(),
      'version': version,
      'latestVersion': latestVersion,
      'title': title,
      'memberId': memberId.toJson(),
      'startDay': startDay,
      'planningTimezone': planningTimezone,
      'revision': revision,
      'editable': editable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProgramView',
      'id': id.toJson(),
      'planId': planId.toJson(),
      'versionId': versionId.toJson(),
      'version': version,
      'latestVersion': latestVersion,
      'title': title,
      'memberId': memberId.toJson(),
      'startDay': startDay,
      'planningTimezone': planningTimezone,
      'revision': revision,
      'editable': editable,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProgramViewImpl extends ProgramView {
  _ProgramViewImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue planId,
    required _isc.UuidValue versionId,
    required int version,
    required int latestVersion,
    required String title,
    required _isc.UuidValue memberId,
    required String startDay,
    required String planningTimezone,
    required int revision,
    required bool editable,
  }) : super._(
         id: id,
         planId: planId,
         versionId: versionId,
         version: version,
         latestVersion: latestVersion,
         title: title,
         memberId: memberId,
         startDay: startDay,
         planningTimezone: planningTimezone,
         revision: revision,
         editable: editable,
       );

  /// Returns a shallow copy of this [ProgramView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProgramView copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? planId,
    _isc.UuidValue? versionId,
    int? version,
    int? latestVersion,
    String? title,
    _isc.UuidValue? memberId,
    String? startDay,
    String? planningTimezone,
    int? revision,
    bool? editable,
  }) {
    return ProgramView(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      versionId: versionId ?? this.versionId,
      version: version ?? this.version,
      latestVersion: latestVersion ?? this.latestVersion,
      title: title ?? this.title,
      memberId: memberId ?? this.memberId,
      startDay: startDay ?? this.startDay,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      revision: revision ?? this.revision,
      editable: editable ?? this.editable,
    );
  }
}
