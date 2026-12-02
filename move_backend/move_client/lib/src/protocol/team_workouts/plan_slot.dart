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

abstract class PlanSlot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlanSlot._({
    required this.slotId,
    required this.dayOffset,
    this.templateVersionId,
    required this.title,
  });

  factory PlanSlot({
    required _isc.UuidValue slotId,
    required int dayOffset,
    _isc.UuidValue? templateVersionId,
    required String title,
  }) = _PlanSlotImpl;

  factory PlanSlot.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanSlot(
      slotId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['slotId']),
      dayOffset: jsonSerialization['dayOffset'] as int,
      templateVersionId: jsonSerialization['templateVersionId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['templateVersionId'],
            ),
      title: jsonSerialization['title'] as String,
    );
  }

  _isc.UuidValue slotId;

  int dayOffset;

  _isc.UuidValue? templateVersionId;

  String title;

  /// Returns a shallow copy of this [PlanSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlanSlot copyWith({
    _isc.UuidValue? slotId,
    int? dayOffset,
    _isc.UuidValue? templateVersionId,
    String? title,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanSlot',
      'slotId': slotId.toJson(),
      'dayOffset': dayOffset,
      if (templateVersionId != null)
        'templateVersionId': templateVersionId?.toJson(),
      'title': title,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanSlot',
      'slotId': slotId.toJson(),
      'dayOffset': dayOffset,
      if (templateVersionId != null)
        'templateVersionId': templateVersionId?.toJson(),
      'title': title,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanSlotImpl extends PlanSlot {
  _PlanSlotImpl({
    required _isc.UuidValue slotId,
    required int dayOffset,
    _isc.UuidValue? templateVersionId,
    required String title,
  }) : super._(
         slotId: slotId,
         dayOffset: dayOffset,
         templateVersionId: templateVersionId,
         title: title,
       );

  /// Returns a shallow copy of this [PlanSlot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlanSlot copyWith({
    _isc.UuidValue? slotId,
    int? dayOffset,
    Object? templateVersionId = _Undefined,
    String? title,
  }) {
    return PlanSlot(
      slotId: slotId ?? this.slotId,
      dayOffset: dayOffset ?? this.dayOffset,
      templateVersionId: templateVersionId is _isc.UuidValue?
          ? templateVersionId
          : this.templateVersionId,
      title: title ?? this.title,
    );
  }
}
