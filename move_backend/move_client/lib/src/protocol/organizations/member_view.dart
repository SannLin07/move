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
import '../organizations/membership_status.dart' as _iixbsbp7;
import '../organizations/organization_role.dart' as _i7lt49m3;

abstract class MemberView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemberView._({
    required this.membershipId,
    required this.displayName,
    required this.email,
    required this.role,
    required this.status,
  });

  factory MemberView({
    required _isc.UuidValue membershipId,
    required String displayName,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _iixbsbp7.MembershipStatus status,
  }) = _MemberViewImpl;

  factory MemberView.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberView(
      membershipId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['membershipId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      role: _i7lt49m3.OrganizationRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      status: _iixbsbp7.MembershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  _isc.UuidValue membershipId;

  String displayName;

  String email;

  _i7lt49m3.OrganizationRole role;

  _iixbsbp7.MembershipStatus status;

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemberView copyWith({
    _isc.UuidValue? membershipId,
    String? displayName,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _iixbsbp7.MembershipStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberView',
      'membershipId': membershipId.toJson(),
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberView',
      'membershipId': membershipId.toJson(),
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MemberViewImpl extends MemberView {
  _MemberViewImpl({
    required _isc.UuidValue membershipId,
    required String displayName,
    required String email,
    required _i7lt49m3.OrganizationRole role,
    required _iixbsbp7.MembershipStatus status,
  }) : super._(
         membershipId: membershipId,
         displayName: displayName,
         email: email,
         role: role,
         status: status,
       );

  /// Returns a shallow copy of this [MemberView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemberView copyWith({
    _isc.UuidValue? membershipId,
    String? displayName,
    String? email,
    _i7lt49m3.OrganizationRole? role,
    _iixbsbp7.MembershipStatus? status,
  }) {
    return MemberView(
      membershipId: membershipId ?? this.membershipId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      role: role ?? this.role,
      status: status ?? this.status,
    );
  }
}
