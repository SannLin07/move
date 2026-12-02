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

abstract class AccountView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AccountView._({
    required this.id,
    required this.email,
    required this.displayName,
    required this.locale,
    required this.planningTimezone,
    this.image,
    required this.platformAdministrator,
  });

  factory AccountView({
    required _isc.UuidValue id,
    required String email,
    required String displayName,
    required String locale,
    required String planningTimezone,
    _idt.ByteData? image,
    required bool platformAdministrator,
  }) = _AccountViewImpl;

  factory AccountView.fromJson(Map<String, dynamic> jsonSerialization) {
    return AccountView(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      email: jsonSerialization['email'] as String,
      displayName: jsonSerialization['displayName'] as String,
      locale: jsonSerialization['locale'] as String,
      planningTimezone: jsonSerialization['planningTimezone'] as String,
      image: jsonSerialization['image'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(jsonSerialization['image']),
      platformAdministrator: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['platformAdministrator'],
      ),
    );
  }

  _isc.UuidValue id;

  String email;

  String displayName;

  String locale;

  String planningTimezone;

  _idt.ByteData? image;

  bool platformAdministrator;

  /// Returns a shallow copy of this [AccountView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AccountView copyWith({
    _isc.UuidValue? id,
    String? email,
    String? displayName,
    String? locale,
    String? planningTimezone,
    _idt.ByteData? image,
    bool? platformAdministrator,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccountView',
      'id': id.toJson(),
      'email': email,
      'displayName': displayName,
      'locale': locale,
      'planningTimezone': planningTimezone,
      if (image != null) 'image': image?.toJson(),
      'platformAdministrator': platformAdministrator,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccountView',
      'id': id.toJson(),
      'email': email,
      'displayName': displayName,
      'locale': locale,
      'planningTimezone': planningTimezone,
      if (image != null) 'image': image?.toJson(),
      'platformAdministrator': platformAdministrator,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AccountViewImpl extends AccountView {
  _AccountViewImpl({
    required _isc.UuidValue id,
    required String email,
    required String displayName,
    required String locale,
    required String planningTimezone,
    _idt.ByteData? image,
    required bool platformAdministrator,
  }) : super._(
         id: id,
         email: email,
         displayName: displayName,
         locale: locale,
         planningTimezone: planningTimezone,
         image: image,
         platformAdministrator: platformAdministrator,
       );

  /// Returns a shallow copy of this [AccountView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AccountView copyWith({
    _isc.UuidValue? id,
    String? email,
    String? displayName,
    String? locale,
    String? planningTimezone,
    Object? image = _Undefined,
    bool? platformAdministrator,
  }) {
    return AccountView(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      locale: locale ?? this.locale,
      planningTimezone: planningTimezone ?? this.planningTimezone,
      image: image is _idt.ByteData? ? image : this.image?.clone(),
      platformAdministrator:
          platformAdministrator ?? this.platformAdministrator,
    );
  }
}
