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

abstract class PrescriptionInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PrescriptionInput._({
    required this.exerciseId,
    required this.sets,
    required this.target,
    required this.unit,
    required this.restSeconds,
  });

  factory PrescriptionInput({
    required _isc.UuidValue exerciseId,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) = _PrescriptionInputImpl;

  factory PrescriptionInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return PrescriptionInput(
      exerciseId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['exerciseId'],
      ),
      sets: jsonSerialization['sets'] as int,
      target: jsonSerialization['target'] as int,
      unit: jsonSerialization['unit'] as String,
      restSeconds: jsonSerialization['restSeconds'] as int,
    );
  }

  _isc.UuidValue exerciseId;

  int sets;

  int target;

  String unit;

  int restSeconds;

  /// Returns a shallow copy of this [PrescriptionInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PrescriptionInput copyWith({
    _isc.UuidValue? exerciseId,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PrescriptionInput',
      'exerciseId': exerciseId.toJson(),
      'sets': sets,
      'target': target,
      'unit': unit,
      'restSeconds': restSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PrescriptionInput',
      'exerciseId': exerciseId.toJson(),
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

class _PrescriptionInputImpl extends PrescriptionInput {
  _PrescriptionInputImpl({
    required _isc.UuidValue exerciseId,
    required int sets,
    required int target,
    required String unit,
    required int restSeconds,
  }) : super._(
         exerciseId: exerciseId,
         sets: sets,
         target: target,
         unit: unit,
         restSeconds: restSeconds,
       );

  /// Returns a shallow copy of this [PrescriptionInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PrescriptionInput copyWith({
    _isc.UuidValue? exerciseId,
    int? sets,
    int? target,
    String? unit,
    int? restSeconds,
  }) {
    return PrescriptionInput(
      exerciseId: exerciseId ?? this.exerciseId,
      sets: sets ?? this.sets,
      target: target ?? this.target,
      unit: unit ?? this.unit,
      restSeconds: restSeconds ?? this.restSeconds,
    );
  }
}
