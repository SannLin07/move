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
import '../organizations/invitation_view.dart' as _ist1b37s;

abstract class IssuedInvitation
    implements _is.SerializableModel, _is.ProtocolSerialization {
  IssuedInvitation._({required this.invitation, required this.token});

  factory IssuedInvitation({
    required _ist1b37s.InvitationView invitation,
    required String token,
  }) = _IssuedInvitationImpl;

  factory IssuedInvitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssuedInvitation(
      invitation: _iv4acuym.Protocol().deserialize<_ist1b37s.InvitationView>(
        jsonSerialization['invitation'],
      ),
      token: jsonSerialization['token'] as String,
    );
  }

  _ist1b37s.InvitationView invitation;

  String token;

  /// Returns a shallow copy of this [IssuedInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IssuedInvitation copyWith({
    _ist1b37s.InvitationView? invitation,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssuedInvitation',
      'invitation': invitation.toJson(),
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssuedInvitation',
      'invitation': invitation.toJsonForProtocol(),
      'token': token,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _IssuedInvitationImpl extends IssuedInvitation {
  _IssuedInvitationImpl({
    required _ist1b37s.InvitationView invitation,
    required String token,
  }) : super._(invitation: invitation, token: token);

  /// Returns a shallow copy of this [IssuedInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  IssuedInvitation copyWith({
    _ist1b37s.InvitationView? invitation,
    String? token,
  }) {
    return IssuedInvitation(
      invitation: invitation ?? this.invitation.copyWith(),
      token: token ?? this.token,
    );
  }
}
