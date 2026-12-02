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

abstract class TrainerAssignmentView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrainerAssignmentView._({
    required this.trainerMembershipId,
    required this.memberMembershipId,
    required this.trainerName,
    required this.memberName,
  });

  factory TrainerAssignmentView({
    required _isc.UuidValue trainerMembershipId,
    required _isc.UuidValue memberMembershipId,
    required String trainerName,
    required String memberName,
  }) = _TrainerAssignmentViewImpl;

  factory TrainerAssignmentView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TrainerAssignmentView(
      trainerMembershipId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['trainerMembershipId'],
      ),
      memberMembershipId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberMembershipId'],
      ),
      trainerName: jsonSerialization['trainerName'] as String,
      memberName: jsonSerialization['memberName'] as String,
    );
  }

  _isc.UuidValue trainerMembershipId;

  _isc.UuidValue memberMembershipId;

  String trainerName;

  String memberName;

  /// Returns a shallow copy of this [TrainerAssignmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrainerAssignmentView copyWith({
    _isc.UuidValue? trainerMembershipId,
    _isc.UuidValue? memberMembershipId,
    String? trainerName,
    String? memberName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrainerAssignmentView',
      'trainerMembershipId': trainerMembershipId.toJson(),
      'memberMembershipId': memberMembershipId.toJson(),
      'trainerName': trainerName,
      'memberName': memberName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrainerAssignmentView',
      'trainerMembershipId': trainerMembershipId.toJson(),
      'memberMembershipId': memberMembershipId.toJson(),
      'trainerName': trainerName,
      'memberName': memberName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TrainerAssignmentViewImpl extends TrainerAssignmentView {
  _TrainerAssignmentViewImpl({
    required _isc.UuidValue trainerMembershipId,
    required _isc.UuidValue memberMembershipId,
    required String trainerName,
    required String memberName,
  }) : super._(
         trainerMembershipId: trainerMembershipId,
         memberMembershipId: memberMembershipId,
         trainerName: trainerName,
         memberName: memberName,
       );

  /// Returns a shallow copy of this [TrainerAssignmentView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrainerAssignmentView copyWith({
    _isc.UuidValue? trainerMembershipId,
    _isc.UuidValue? memberMembershipId,
    String? trainerName,
    String? memberName,
  }) {
    return TrainerAssignmentView(
      trainerMembershipId: trainerMembershipId ?? this.trainerMembershipId,
      memberMembershipId: memberMembershipId ?? this.memberMembershipId,
      trainerName: trainerName ?? this.trainerName,
      memberName: memberName ?? this.memberName,
    );
  }
}
