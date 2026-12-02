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
import 'dart:typed_data' as _idt;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../organizations/organization_kind.dart' as _ivwsiuie;
import '../organizations/organization_role.dart' as _i7lt49m3;

abstract class WorkspaceView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkspaceView._({
    required this.id,
    required this.name,
    required this.description,
    required this.kind,
    required this.active,
    this.role,
    this.membershipId,
    required this.planningTimezone,
    required this.memberInfoVisible,
    this.logo,
  });

  factory WorkspaceView({
    required _isc.UuidValue id,
    required String name,
    required String description,
    required _ivwsiuie.OrganizationKind kind,
    required bool active,
    _i7lt49m3.OrganizationRole? role,
    _isc.UuidValue? membershipId,
    required String planningTimezone,
    required bool memberInfoVisible,
    _idt.ByteData? logo,
  }) = _WorkspaceViewImpl;

  factory WorkspaceView.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkspaceView(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      kind: _ivwsiuie.OrganizationKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      role: jsonSerialization['role'] == null
          ? null
          : _i7lt49m3.OrganizationRole.fromJson(
              (jsonSerialization['role'] as String),
            ),
      membershipId: jsonSerialization['membershipId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['membershipId'],
            ),
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      memberInfoVisible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['memberInfoVisible'],
      ),
      logo: jsonSerialization['logo'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(jsonSerialization['logo']),
    );
  }

  _isc.UuidValue id;

  String name;

  String description;

  _ivwsiuie.OrganizationKind kind;

  bool active;

  _i7lt49m3.OrganizationRole? role;

  _isc.UuidValue? membershipId;

  String planningTimezone;

  bool memberInfoVisible;

  _idt.ByteData? logo;

  /// Returns a shallow copy of this [WorkspaceView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkspaceView copyWith({
    _isc.UuidValue? id,
    String? name,
    String? description,
    _ivwsiuie.OrganizationKind? kind,
    bool? active,
    _i7lt49m3.OrganizationRole? role,
    _isc.UuidValue? membershipId,
    String? planningTimezone,
    bool? memberInfoVisible,
    _idt.ByteData? logo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkspaceView',
      'id': id.toJson(),
      'name': name,
      'description': description,
      'kind': kind.toJson(),
      'active': active,
      if (role != null) 'role': role?.toJson(),
      if (membershipId != null) 'membershipId': membershipId?.toJson(),
      'planningTimezone': planningTimezone,
      'memberInfoVisible': memberInfoVisible,
      if (logo != null) 'logo': logo?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkspaceView',
      'id': id.toJson(),
      'name': name,
      'description': description,
      'kind': kind.toJson(),
      'active': active,
      if (role != null) 'role': role?.toJson(),
      if (membershipId != null) 'membershipId': membershipId?.toJson(),
      'planningTimezone': planningTimezone,
      'memberInfoVisible': memberInfoVisible,
      if (logo != null) 'logo': logo?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkspaceViewImpl extends WorkspaceView {
  _WorkspaceViewImpl({
    required _isc.UuidValue id,
    required String name,
    required String description,
    required _ivwsiuie.OrganizationKind kind,
    required bool active,
    _i7lt49m3.OrganizationRole? role,
    _isc.UuidValue? membershipId,
    required String planningTimezone,
    required bool memberInfoVisible,
    _idt.ByteData? logo,
  }) : super._(
         id: id,
         name: name,
         description: description,
         kind: kind,
         active: active,
         role: role,
         membershipId: membershipId,
         planningTimezone: planningTimezone,
         memberInfoVisible: memberInfoVisible,
         logo: logo,
       );

  /// Returns a shallow copy of this [WorkspaceView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkspaceView copyWith({
    _isc.UuidValue? id,
    String? name,
    String? description,
    _ivwsiuie.OrganizationKind? kind,
    bool? active,
    Object? role = _Undefined,
    Object? membershipId = _Undefined,
    String? planningTimezone,
    bool? memberInfoVisible,
    Object? logo = _Undefined,
  }) {
    return WorkspaceView(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      kind: kind ?? this.kind,
      active: active ?? this.active,
      role: role is _i7lt49m3.OrganizationRole? ? role : this.role,
      membershipId: membershipId is _isc.UuidValue?
          ? membershipId
          : this.membershipId,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      memberInfoVisible: memberInfoVisible ?? this.memberInfoVisible,
      logo: logo is _idt.ByteData? ? logo : this.logo?.clone(),
    );
  }
}
