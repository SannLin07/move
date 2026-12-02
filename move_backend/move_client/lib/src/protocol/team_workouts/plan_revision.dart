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
import 'package:move_client/src/protocol/protocol.dart' as _in67hefa;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../team_workouts/plan_slot.dart' as _icum0z22;

abstract class PlanRevision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlanRevision._({
    required this.id,
    required this.version,
    required this.title,
    required this.notes,
    required this.publishedAt,
    required this.slots,
  });

  factory PlanRevision({
    required _isc.UuidValue id,
    required int version,
    required String title,
    required String notes,
    required DateTime publishedAt,
    required List<_icum0z22.PlanSlot> slots,
  }) = _PlanRevisionImpl;

  factory PlanRevision.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanRevision(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      version: jsonSerialization['version'] as int,
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String,
      publishedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['publishedAt'],
      ),
      slots: _in67hefa.Protocol().deserialize<List<_icum0z22.PlanSlot>>(
        jsonSerialization['slots'],
      ),
    );
  }

  _isc.UuidValue id;

  int version;

  String title;

  String notes;

  DateTime publishedAt;

  List<_icum0z22.PlanSlot> slots;

  /// Returns a shallow copy of this [PlanRevision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlanRevision copyWith({
    _isc.UuidValue? id,
    int? version,
    String? title,
    String? notes,
    DateTime? publishedAt,
    List<_icum0z22.PlanSlot>? slots,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanRevision',
      'id': id.toJson(),
      'version': version,
      'title': title,
      'notes': notes,
      'publishedAt': publishedAt.toJson(),
      'slots': slots.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanRevision',
      'id': id.toJson(),
      'version': version,
      'title': title,
      'notes': notes,
      'publishedAt': publishedAt.toJson(),
      'slots': slots.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlanRevisionImpl extends PlanRevision {
  _PlanRevisionImpl({
    required _isc.UuidValue id,
    required int version,
    required String title,
    required String notes,
    required DateTime publishedAt,
    required List<_icum0z22.PlanSlot> slots,
  }) : super._(
         id: id,
         version: version,
         title: title,
         notes: notes,
         publishedAt: publishedAt,
         slots: slots,
       );

  /// Returns a shallow copy of this [PlanRevision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlanRevision copyWith({
    _isc.UuidValue? id,
    int? version,
    String? title,
    String? notes,
    DateTime? publishedAt,
    List<_icum0z22.PlanSlot>? slots,
  }) {
    return PlanRevision(
      id: id ?? this.id,
      version: version ?? this.version,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      publishedAt: publishedAt ?? this.publishedAt,
      slots: slots ?? this.slots.map((e0) => e0.copyWith()).toList(),
    );
  }
}
