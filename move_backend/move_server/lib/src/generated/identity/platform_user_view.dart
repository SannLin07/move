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

abstract class PlatformUserView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PlatformUserView._({
    required this.id,
    required this.displayName,
    required this.email,
    required this.blocked,
    required this.administrator,
  });

  factory PlatformUserView({
    required _is.UuidValue id,
    required String displayName,
    required String email,
    required bool blocked,
    required bool administrator,
  }) = _PlatformUserViewImpl;

  factory PlatformUserView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlatformUserView(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      blocked: _is.BoolJsonExtension.fromJson(jsonSerialization['blocked']),
      administrator: _is.BoolJsonExtension.fromJson(
        jsonSerialization['administrator'],
      ),
    );
  }

  _is.UuidValue id;

  String displayName;

  String email;

  bool blocked;

  bool administrator;

  /// Returns a shallow copy of this [PlatformUserView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlatformUserView copyWith({
    _is.UuidValue? id,
    String? displayName,
    String? email,
    bool? blocked,
    bool? administrator,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformUserView',
      'id': id.toJson(),
      'displayName': displayName,
      'email': email,
      'blocked': blocked,
      'administrator': administrator,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformUserView',
      'id': id.toJson(),
      'displayName': displayName,
      'email': email,
      'blocked': blocked,
      'administrator': administrator,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PlatformUserViewImpl extends PlatformUserView {
  _PlatformUserViewImpl({
    required _is.UuidValue id,
    required String displayName,
    required String email,
    required bool blocked,
    required bool administrator,
  }) : super._(
         id: id,
         displayName: displayName,
         email: email,
         blocked: blocked,
         administrator: administrator,
       );

  /// Returns a shallow copy of this [PlatformUserView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlatformUserView copyWith({
    _is.UuidValue? id,
    String? displayName,
    String? email,
    bool? blocked,
    bool? administrator,
  }) {
    return PlatformUserView(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      blocked: blocked ?? this.blocked,
      administrator: administrator ?? this.administrator,
    );
  }
}
