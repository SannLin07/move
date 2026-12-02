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

abstract class PrescriptionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PrescriptionView._({
    this.exerciseId,
    required this.name,
    required this.instructions,
    required this.equipment,
    this.mediaUrl,
    required this.sets,
    required this.target,
    required this.unit,
    required this.restSeconds,
  });

  factory PrescriptionView({
    _isc.UuidValue? exerciseId,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) = _PrescriptionViewImpl;

  factory PrescriptionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PrescriptionView(
      exerciseId: jsonSerialization['exerciseId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['exerciseId'],
            ),
      name: jsonSerialization['name'] as String,
      instructions: jsonSerialization['instructions'] as String,
      equipment: jsonSerialization['equipment'] as String,
      mediaUrl: jsonSerialization['mediaUrl'] as String?,
      sets: jsonSerialization['sets'] as int,
      target: jsonSerialization['target'] as int,
      unit: jsonSerialization['unit'] as String,
      restSeconds: jsonSerialization['restSeconds'] as int,
    );
  }

  _isc.UuidValue? exerciseId;

  String name;

  String instructions;

  String equipment;

  String? mediaUrl;

  int sets;

  int target;

  String unit;

  int restSeconds;

  /// Returns a shallow copy of this [PrescriptionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PrescriptionView copyWith({
    _isc.UuidValue? exerciseId,
    String? name,
    String? instructions,
    String? equipment,
    String? mediaUrl,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PrescriptionView',
      if (exerciseId != null) 'exerciseId': exerciseId?.toJson(),
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      'sets': sets,
      'target': target,
      'unit': unit,
      'restSeconds': restSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PrescriptionView',
      if (exerciseId != null) 'exerciseId': exerciseId?.toJson(),
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      'sets': sets,
      'target': target,
      'unit': unit,
      'restSeconds': restSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PrescriptionViewImpl extends PrescriptionView {
  _PrescriptionViewImpl({
    _isc.UuidValue? exerciseId,
    required String name,
    required String instructions,
    required String equipment,
    String? mediaUrl,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) : super._(
         exerciseId: exerciseId,
         name: name,
         instructions: instructions,
         equipment: equipment,
         mediaUrl: mediaUrl,
         sets: sets,
         target: target,
         unit: unit,
         restSeconds: restSeconds,
       );

  /// Returns a shallow copy of this [PrescriptionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PrescriptionView copyWith({
    Object? exerciseId = _Undefined,
    String? name,
    String? instructions,
    String? equipment,
    Object? mediaUrl = _Undefined,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  }) {
    return PrescriptionView(
      exerciseId: exerciseId is _isc.UuidValue? ? exerciseId : this.exerciseId,
      name: name ?? this.name,
      instructions: instructions ?? this.instructions,
      equipment: equipment ?? this.equipment,
      mediaUrl: mediaUrl is String? ? mediaUrl : this.mediaUrl,
      sets: sets ?? this.sets,
      target: target ?? this.target,
      unit: unit ?? this.unit,
      restSeconds: restSeconds ?? this.restSeconds,
    );
  }
}
