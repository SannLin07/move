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
import '../organizations/invitation_status.dart' as _i31rl5n9;
import '../organizations/organization_role.dart' as _i7lt49m3;

abstract class InvitationView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InvitationView._({
    required this.id,
    required this.organizationId,
    required this.organizationName,
    required this.email,
    required this.role,
    required this.status,
    required this.expiresAt,
  });

  factory InvitationView({
    required _isc.UuidValue id,
    required _isc.UuidValue organizationId,
    required String organizationName,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _i31rl5n9.InvitationStatus status,
    required DateTime expiresAt,
  }) = _InvitationViewImpl;

  factory InvitationView.fromJson(Map<String, dynamic> jsonSerialization) {
    return InvitationView(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      organizationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['organizationId'],
      ),
      organizationName: jsonSerialization['organizationName'] as String,
      email: jsonSerialization['email'] as String,
      role: _i7lt49m3.OrganizationRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      status: _i31rl5n9.InvitationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue organizationId;

  String organizationName;

  String email;

  _i7lt49m3.OrganizationRole role;

  _i31rl5n9.InvitationStatus status;

  DateTime expiresAt;

  /// Returns a shallow copy of this [InvitationView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InvitationView copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? organizationId,
    String? organizationName,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _i31rl5n9.InvitationStatus? status,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InvitationView',
      'id': id.toJson(),
      'organizationId': organizationId.toJson(),
      'organizationName': organizationName,
      'email': email,
      'role': role.toJson(),
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InvitationView',
      'id': id.toJson(),
      'organizationId': organizationId.toJson(),
      'organizationName': organizationName,
      'email': email,
      'role': role.toJson(),
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _InvitationViewImpl extends InvitationView {
  _InvitationViewImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue organizationId,
    required String organizationName,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _i31rl5n9.InvitationStatus status,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         organizationName: organizationName,
         email: email,
         role: role,
         status: status,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [InvitationView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InvitationView copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? organizationId,
    String? organizationName,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _i31rl5n9.InvitationStatus? status,
    DateTime? expiresAt,
  }) {
    return InvitationView(
      id: id ?? this.id,
      organizationId: organizationId ?? this.organizationId,
      organizationName: organizationName ?? this.organizationName,
      email: email ?? this.email,
      role: role ?? this.role,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
