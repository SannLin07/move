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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:move_client/src/protocol/identity/account_view.dart'
    as _iqpmimc1;
import 'package:move_client/src/protocol/identity/platform_overview.dart'
    as _i130f4q1;
import 'package:move_client/src/protocol/identity/platform_user_view.dart'
    as _in9t387l;
import 'package:move_client/src/protocol/organizations/invitation_view.dart'
    as _imerczcn;
import 'package:move_client/src/protocol/organizations/issued_invitation.dart'
    as _i09cs7ok;
import 'package:move_client/src/protocol/organizations/member_view.dart'
    as _itj2ljly;
import 'package:move_client/src/protocol/organizations/membership_status.dart'
    as _irl94e4z;
import 'package:move_client/src/protocol/organizations/organization_role.dart'
    as _ipgcs7gu;
import 'package:move_client/src/protocol/organizations/trainer_assignment_view.dart'
    as _ir84wm0s;
import 'package:move_client/src/protocol/organizations/workspace_view.dart'
    as _iu2oe3ac;
import 'package:move_client/src/protocol/team_workouts/exercise_category_view.dart'
    as _ijq3qztw;
import 'package:move_client/src/protocol/team_workouts/exercise_view.dart'
    as _i9rfea7w;
import 'package:move_client/src/protocol/team_workouts/plan_revision.dart'
    as _ica7imyf;
import 'package:move_client/src/protocol/team_workouts/plan_slot.dart'
    as _i6lsmr6q;
import 'package:move_client/src/protocol/team_workouts/prescription_input.dart'
    as _il81plew;
import 'package:move_client/src/protocol/team_workouts/program_view.dart'
    as _i6ytxi9l;
import 'package:move_client/src/protocol/team_workouts/team_execution_state.dart'
    as _ick5wg4b;
import 'package:move_client/src/protocol/team_workouts/team_workout_view.dart'
    as _ivob0tun;
import 'package:move_client/src/protocol/team_workouts/template_revision.dart'
    as _ikrbah4v;
import 'package:move_client/src/protocol/team_workouts/workout_publication.dart'
    as _i56eds4c;
import 'package:move_client/src/protocol/workout_sync/workout_sync_command.dart'
    as _i9iiveoe;
import 'package:move_client/src/protocol/workout_sync/workout_sync_page.dart'
    as _i3x6zp2s;
import 'package:move_client/src/protocol/workout_sync/workout_sync_result.dart'
    as _ihlkhe0d;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  _ida.Future<_iqpmimc1.AccountView> getMe() =>
      caller.callServerEndpoint<_iqpmimc1.AccountView>('account', 'getMe', {});

  _ida.Future<_iqpmimc1.AccountView> updateProfile(
    String displayName,
    String locale,
    String timezone,
  ) => caller.callServerEndpoint<_iqpmimc1.AccountView>(
    'account',
    'updateProfile',
    {'displayName': displayName, 'locale': locale, 'timezone': timezone},
  );

  _ida.Future<_iqpmimc1.AccountView> setProfileImage(_idt.ByteData? bytes) =>
      caller.callServerEndpoint<_iqpmimc1.AccountView>(
        'account',
        'setProfileImage',
        {'bytes': bytes},
      );

  _ida.Future<void> deleteAccount(String password) =>
      caller.callServerEndpoint<void>('account', 'deleteAccount', {
        'password': password,
      });
}

/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>('emailIdp', 'login', {
    'email': email,
    'password': password,
  });

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) =>
      caller.callServerEndpoint<String>('emailIdp', 'verifyRegistrationCode', {
        'accountRequestId': accountRequestId,
        'verificationCode': verificationCode,
      });

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {'registrationToken': registrationToken, 'password': password},
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) =>
      caller.callServerEndpoint<String>('emailIdp', 'verifyPasswordResetCode', {
        'passwordResetRequestId': passwordResetRequestId,
        'verificationCode': verificationCode,
      });

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>('emailIdp', 'finishPasswordReset', {
    'finishPasswordResetToken': finishPasswordResetToken,
    'newPassword': newPassword,
  });

  @override
  _ida.Future<bool> hasAccount() =>
      caller.callServerEndpoint<bool>('emailIdp', 'hasAccount', {});
}

/// {@category Endpoint}
class EndpointPlatformAdmin extends _isc.EndpointRef {
  EndpointPlatformAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'platformAdmin';

  _ida.Future<_i130f4q1.PlatformOverview> overview() =>
      caller.callServerEndpoint<_i130f4q1.PlatformOverview>(
        'platformAdmin',
        'overview',
        {},
      );

  _ida.Future<List<_iu2oe3ac.WorkspaceView>> listOrganizations({
    required int offset,
  }) => caller.callServerEndpoint<List<_iu2oe3ac.WorkspaceView>>(
    'platformAdmin',
    'listOrganizations',
    {'offset': offset},
  );

  _ida.Future<void> deactivateOrganization(_isc.UuidValue organizationId) =>
      caller.callServerEndpoint<void>(
        'platformAdmin',
        'deactivateOrganization',
        {'organizationId': organizationId},
      );

  _ida.Future<List<_in9t387l.PlatformUserView>> listUsers({
    required int offset,
  }) => caller.callServerEndpoint<List<_in9t387l.PlatformUserView>>(
    'platformAdmin',
    'listUsers',
    {'offset': offset},
  );

  _ida.Future<void> setUserBlocked(_isc.UuidValue authUserId, bool blocked) =>
      caller.callServerEndpoint<void>('platformAdmin', 'setUserBlocked', {
        'authUserId': authUserId,
        'blocked': blocked,
      });
}

/// {@category Endpoint}
class EndpointInvitations extends _isc.EndpointRef {
  EndpointInvitations(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'invitations';

  _ida.Future<_i09cs7ok.IssuedInvitation> invite(
    _isc.UuidValue organizationId,
    String email,
    _ipgcs7gu.OrganizationRole role,
  ) => caller.callServerEndpoint<_i09cs7ok.IssuedInvitation>(
    'invitations',
    'invite',
    {'organizationId': organizationId, 'email': email, 'role': role},
  );

  _ida.Future<_i09cs7ok.IssuedInvitation> resend(
    _isc.UuidValue organizationId,
    _isc.UuidValue invitationId,
  ) => caller.callServerEndpoint<_i09cs7ok.IssuedInvitation>(
    'invitations',
    'resend',
    {'organizationId': organizationId, 'invitationId': invitationId},
  );

  _ida.Future<List<_imerczcn.InvitationView>> listInvitations(
    _isc.UuidValue organizationId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_imerczcn.InvitationView>>(
    'invitations',
    'listInvitations',
    {'organizationId': organizationId, 'offset': offset},
  );

  _ida.Future<List<_imerczcn.InvitationView>> listIncoming({
    required int offset,
  }) => caller.callServerEndpoint<List<_imerczcn.InvitationView>>(
    'invitations',
    'listIncoming',
    {'offset': offset},
  );

  _ida.Future<void> cancel(
    _isc.UuidValue organizationId,
    _isc.UuidValue invitationId,
  ) => caller.callServerEndpoint<void>('invitations', 'cancel', {
    'organizationId': organizationId,
    'invitationId': invitationId,
  });

  _ida.Future<void> accept(_isc.UuidValue organizationId, String token) =>
      caller.callServerEndpoint<void>('invitations', 'accept', {
        'organizationId': organizationId,
        'token': token,
      });

  _ida.Future<void> reject(
    _isc.UuidValue organizationId,
    _isc.UuidValue invitationId,
  ) => caller.callServerEndpoint<void>('invitations', 'reject', {
    'organizationId': organizationId,
    'invitationId': invitationId,
  });
}

/// {@category Endpoint}
class EndpointMemberships extends _isc.EndpointRef {
  EndpointMemberships(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'memberships';

  _ida.Future<List<_itj2ljly.MemberView>> listMembers(
    _isc.UuidValue organizationId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_itj2ljly.MemberView>>(
    'memberships',
    'listMembers',
    {'organizationId': organizationId, 'offset': offset},
  );

  _ida.Future<void> changeRole(
    _isc.UuidValue organizationId,
    _isc.UuidValue membershipId,
    _ipgcs7gu.OrganizationRole role,
  ) => caller.callServerEndpoint<void>('memberships', 'changeRole', {
    'organizationId': organizationId,
    'membershipId': membershipId,
    'role': role,
  });

  _ida.Future<void> setStatus(
    _isc.UuidValue organizationId,
    _isc.UuidValue membershipId,
    _irl94e4z.MembershipStatus status,
  ) => caller.callServerEndpoint<void>('memberships', 'setStatus', {
    'organizationId': organizationId,
    'membershipId': membershipId,
    'status': status,
  });
}

/// {@category Endpoint}
class EndpointOrganizations extends _isc.EndpointRef {
  EndpointOrganizations(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organizations';

  _ida.Future<List<_iu2oe3ac.WorkspaceView>> listWorkspaces() =>
      caller.callServerEndpoint<List<_iu2oe3ac.WorkspaceView>>(
        'organizations',
        'listWorkspaces',
        {},
      );

  _ida.Future<_iu2oe3ac.WorkspaceView> getWorkspace(
    _isc.UuidValue organizationId,
  ) => caller.callServerEndpoint<_iu2oe3ac.WorkspaceView>(
    'organizations',
    'getWorkspace',
    {'organizationId': organizationId},
  );

  _ida.Future<_iu2oe3ac.WorkspaceView> createOrganization(
    String name,
    String description,
    String timezone,
  ) => caller.callServerEndpoint<_iu2oe3ac.WorkspaceView>(
    'organizations',
    'createOrganization',
    {'name': name, 'description': description, 'timezone': timezone},
  );

  _ida.Future<_iu2oe3ac.WorkspaceView> updateOrganization(
    _isc.UuidValue organizationId,
    String name,
    String description,
    String timezone,
    bool memberInfoVisible,
  ) => caller.callServerEndpoint<_iu2oe3ac.WorkspaceView>(
    'organizations',
    'updateOrganization',
    {
      'organizationId': organizationId,
      'name': name,
      'description': description,
      'timezone': timezone,
      'memberInfoVisible': memberInfoVisible,
    },
  );

  _ida.Future<void> setLogo(
    _isc.UuidValue organizationId,
    _idt.ByteData? bytes,
  ) => caller.callServerEndpoint<void>('organizations', 'setLogo', {
    'organizationId': organizationId,
    'bytes': bytes,
  });

  _ida.Future<void> deactivateOrganization(_isc.UuidValue organizationId) =>
      caller.callServerEndpoint<void>(
        'organizations',
        'deactivateOrganization',
        {'organizationId': organizationId},
      );
}

/// {@category Endpoint}
class EndpointTrainers extends _isc.EndpointRef {
  EndpointTrainers(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trainers';

  _ida.Future<List<_ir84wm0s.TrainerAssignmentView>> listAssignments(
    _isc.UuidValue organizationId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_ir84wm0s.TrainerAssignmentView>>(
    'trainers',
    'listAssignments',
    {'organizationId': organizationId, 'offset': offset},
  );

  _ida.Future<void> assignMember(
    _isc.UuidValue organizationId,
    _isc.UuidValue trainerMembershipId,
    _isc.UuidValue memberMembershipId,
  ) => caller.callServerEndpoint<void>('trainers', 'assignMember', {
    'organizationId': organizationId,
    'trainerMembershipId': trainerMembershipId,
    'memberMembershipId': memberMembershipId,
  });

  _ida.Future<void> removeAssignment(
    _isc.UuidValue organizationId,
    _isc.UuidValue trainerMembershipId,
    _isc.UuidValue memberMembershipId,
  ) => caller.callServerEndpoint<void>('trainers', 'removeAssignment', {
    'organizationId': organizationId,
    'trainerMembershipId': trainerMembershipId,
    'memberMembershipId': memberMembershipId,
  });

  _ida.Future<List<_itj2ljly.MemberView>> listAssignedMembers(
    _isc.UuidValue organizationId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_itj2ljly.MemberView>>(
    'trainers',
    'listAssignedMembers',
    {'organizationId': organizationId, 'offset': offset},
  );

  _ida.Future<_itj2ljly.MemberView> getAssignedMember(
    _isc.UuidValue organizationId,
    _isc.UuidValue memberMembershipId,
  ) => caller.callServerEndpoint<_itj2ljly.MemberView>(
    'trainers',
    'getAssignedMember',
    {
      'organizationId': organizationId,
      'memberMembershipId': memberMembershipId,
    },
  );
}

/// {@category Endpoint}
class EndpointExerciseLibrary extends _isc.EndpointRef {
  EndpointExerciseLibrary(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'exerciseLibrary';

  _ida.Future<List<_ijq3qztw.ExerciseCategoryView>> listCategories(
    _isc.UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => caller.callServerEndpoint<List<_ijq3qztw.ExerciseCategoryView>>(
    'exerciseLibrary',
    'listCategories',
    {'org': org, 'includeArchived': includeArchived, 'offset': offset},
  );

  _ida.Future<_ijq3qztw.ExerciseCategoryView> saveCategory(
    _isc.UuidValue org,
    _isc.UuidValue? id,
    int expectedRevision,
    String name,
    bool archived,
  ) => caller.callServerEndpoint<_ijq3qztw.ExerciseCategoryView>(
    'exerciseLibrary',
    'saveCategory',
    {
      'org': org,
      'id': id,
      'expectedRevision': expectedRevision,
      'name': name,
      'archived': archived,
    },
  );

  _ida.Future<List<_i9rfea7w.ExerciseView>> listExercises(
    _isc.UuidValue org, {
    required _isc.UuidValue? categoryId,
    required bool includeArchived,
    required int offset,
  }) => caller.callServerEndpoint<List<_i9rfea7w.ExerciseView>>(
    'exerciseLibrary',
    'listExercises',
    {
      'org': org,
      'categoryId': categoryId,
      'includeArchived': includeArchived,
      'offset': offset,
    },
  );

  _ida.Future<_i9rfea7w.ExerciseView> saveExercise(
    _isc.UuidValue org,
    _isc.UuidValue? id,
    int expectedRevision,
    _isc.UuidValue? categoryId,
    String name,
    String instructions,
    String equipment,
    String? mediaUrl,
    bool archived,
  ) => caller.callServerEndpoint<_i9rfea7w.ExerciseView>(
    'exerciseLibrary',
    'saveExercise',
    {
      'org': org,
      'id': id,
      'expectedRevision': expectedRevision,
      'categoryId': categoryId,
      'name': name,
      'instructions': instructions,
      'equipment': equipment,
      'mediaUrl': mediaUrl,
      'archived': archived,
    },
  );
}

/// {@category Endpoint}
class EndpointTeamExecution extends _isc.EndpointRef {
  EndpointTeamExecution(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teamExecution';

  _ida.Future<_ick5wg4b.TeamExecutionState> openWorkout(
    _isc.UuidValue org,
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ick5wg4b.TeamExecutionState>(
    'teamExecution',
    'openWorkout',
    {'org': org, 'id': id},
  );

  _ida.Future<_ick5wg4b.TeamExecutionState> saveProgress(
    _isc.UuidValue org,
    _isc.UuidValue id,
    int revision,
    String payload,
  ) => caller.callServerEndpoint<_ick5wg4b.TeamExecutionState>(
    'teamExecution',
    'saveProgress',
    {'org': org, 'id': id, 'revision': revision, 'payload': payload},
  );
}

/// {@category Endpoint}
class EndpointTeamScheduling extends _isc.EndpointRef {
  EndpointTeamScheduling(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teamScheduling';

  _ida.Future<List<_itj2ljly.MemberView>> listCoachingMembers(
    _isc.UuidValue org, {
    required int offset,
  }) => caller.callServerEndpoint<List<_itj2ljly.MemberView>>(
    'teamScheduling',
    'listCoachingMembers',
    {'org': org, 'offset': offset},
  );

  _ida.Future<List<_ivob0tun.TeamWorkoutView>> listSchedule(
    _isc.UuidValue org,
    _isc.UuidValue? memberId, {
    required bool upcoming,
    required int offset,
  }) => caller.callServerEndpoint<List<_ivob0tun.TeamWorkoutView>>(
    'teamScheduling',
    'listSchedule',
    {'org': org, 'memberId': memberId, 'upcoming': upcoming, 'offset': offset},
  );

  _ida.Future<_ivob0tun.TeamWorkoutView> scheduledWorkout(
    _isc.UuidValue org,
    _isc.UuidValue id,
  ) => caller.callServerEndpoint<_ivob0tun.TeamWorkoutView>(
    'teamScheduling',
    'scheduledWorkout',
    {'org': org, 'id': id},
  );

  _ida.Future<_ivob0tun.TeamWorkoutView> scheduleWorkout(
    _isc.UuidValue org,
    _isc.UuidValue memberId,
    _isc.UuidValue versionId,
    String day,
    _isc.UuidValue requestId,
  ) => caller.callServerEndpoint<_ivob0tun.TeamWorkoutView>(
    'teamScheduling',
    'scheduleWorkout',
    {
      'org': org,
      'memberId': memberId,
      'versionId': versionId,
      'day': day,
      'requestId': requestId,
    },
  );

  _ida.Future<void> reviseSchedule(
    _isc.UuidValue org,
    _isc.UuidValue id,
    int revision,
    String? newDay,
  ) => caller.callServerEndpoint<void>('teamScheduling', 'reviseSchedule', {
    'org': org,
    'id': id,
    'revision': revision,
    'newDay': newDay,
  });

  _ida.Future<List<_i6ytxi9l.ProgramView>> listPrograms(
    _isc.UuidValue org,
    _isc.UuidValue? memberId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_i6ytxi9l.ProgramView>>(
    'teamScheduling',
    'listPrograms',
    {'org': org, 'memberId': memberId, 'offset': offset},
  );

  _ida.Future<_i6ytxi9l.ProgramView> assignPlan(
    _isc.UuidValue org,
    _isc.UuidValue memberId,
    _isc.UuidValue versionId,
    String startDay,
    _isc.UuidValue requestId,
  ) => caller.callServerEndpoint<_i6ytxi9l.ProgramView>(
    'teamScheduling',
    'assignPlan',
    {
      'org': org,
      'memberId': memberId,
      'versionId': versionId,
      'startDay': startDay,
      'requestId': requestId,
    },
  );

  _ida.Future<_i6ytxi9l.ProgramView> updateProgram(
    _isc.UuidValue org,
    _isc.UuidValue id,
    int revision,
  ) => caller.callServerEndpoint<_i6ytxi9l.ProgramView>(
    'teamScheduling',
    'updateProgram',
    {'org': org, 'id': id, 'revision': revision},
  );
}

/// {@category Endpoint}
class EndpointWorkoutPlans extends _isc.EndpointRef {
  EndpointWorkoutPlans(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workoutPlans';

  _ida.Future<List<_i56eds4c.WorkoutPublication>> listPlans(
    _isc.UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => caller.callServerEndpoint<List<_i56eds4c.WorkoutPublication>>(
    'workoutPlans',
    'listPlans',
    {'org': org, 'includeArchived': includeArchived, 'offset': offset},
  );

  _ida.Future<List<_i56eds4c.WorkoutPublication>> planHistory(
    _isc.UuidValue org,
    _isc.UuidValue planId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_i56eds4c.WorkoutPublication>>(
    'workoutPlans',
    'planHistory',
    {'org': org, 'planId': planId, 'offset': offset},
  );

  _ida.Future<_ica7imyf.PlanRevision> planDetails(
    _isc.UuidValue org,
    _isc.UuidValue versionId,
  ) => caller.callServerEndpoint<_ica7imyf.PlanRevision>(
    'workoutPlans',
    'planDetails',
    {'org': org, 'versionId': versionId},
  );

  _ida.Future<_i56eds4c.WorkoutPublication> publishPlan(
    _isc.UuidValue org,
    _isc.UuidValue? planId,
    int expectedVersion,
    String title,
    String notes,
    List<_i6lsmr6q.PlanSlot> slots,
  ) => caller.callServerEndpoint<_i56eds4c.WorkoutPublication>(
    'workoutPlans',
    'publishPlan',
    {
      'org': org,
      'planId': planId,
      'expectedVersion': expectedVersion,
      'title': title,
      'notes': notes,
      'slots': slots,
    },
  );

  _ida.Future<void> archivePlan(
    _isc.UuidValue org,
    _isc.UuidValue id,
    int version,
    bool archived,
  ) => caller.callServerEndpoint<void>('workoutPlans', 'archivePlan', {
    'org': org,
    'id': id,
    'version': version,
    'archived': archived,
  });
}

/// {@category Endpoint}
class EndpointWorkoutTemplates extends _isc.EndpointRef {
  EndpointWorkoutTemplates(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workoutTemplates';

  _ida.Future<List<_i56eds4c.WorkoutPublication>> listTemplates(
    _isc.UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => caller.callServerEndpoint<List<_i56eds4c.WorkoutPublication>>(
    'workoutTemplates',
    'listTemplates',
    {'org': org, 'includeArchived': includeArchived, 'offset': offset},
  );

  _ida.Future<List<_i56eds4c.WorkoutPublication>> templateHistory(
    _isc.UuidValue org,
    _isc.UuidValue templateId, {
    required int offset,
  }) => caller.callServerEndpoint<List<_i56eds4c.WorkoutPublication>>(
    'workoutTemplates',
    'templateHistory',
    {'org': org, 'templateId': templateId, 'offset': offset},
  );

  _ida.Future<_ikrbah4v.TemplateRevision> templateDetails(
    _isc.UuidValue org,
    _isc.UuidValue versionId,
  ) => caller.callServerEndpoint<_ikrbah4v.TemplateRevision>(
    'workoutTemplates',
    'templateDetails',
    {'org': org, 'versionId': versionId},
  );

  _ida.Future<_i56eds4c.WorkoutPublication> publishTemplate(
    _isc.UuidValue org,
    _isc.UuidValue? templateId,
    int expectedVersion,
    String title,
    String notes,
    List<_il81plew.PrescriptionInput> exercises,
  ) => caller.callServerEndpoint<_i56eds4c.WorkoutPublication>(
    'workoutTemplates',
    'publishTemplate',
    {
      'org': org,
      'templateId': templateId,
      'expectedVersion': expectedVersion,
      'title': title,
      'notes': notes,
      'exercises': exercises,
    },
  );

  _ida.Future<void> archiveTemplate(
    _isc.UuidValue org,
    _isc.UuidValue id,
    int version,
    bool archived,
  ) => caller.callServerEndpoint<void>('workoutTemplates', 'archiveTemplate', {
    'org': org,
    'id': id,
    'version': version,
    'archived': archived,
  });
}

/// {@category Endpoint}
class EndpointWorkoutSync extends _isc.EndpointRef {
  EndpointWorkoutSync(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workoutSync';

  _ida.Future<_i3x6zp2s.WorkoutSyncPage> pullChanges(
    _isc.UuidValue profileId,
    _isc.UuidValue organizationId,
    _isc.UuidValue? cursor,
  ) => caller.callServerEndpoint<_i3x6zp2s.WorkoutSyncPage>(
    'workoutSync',
    'pullChanges',
    {
      'profileId': profileId,
      'organizationId': organizationId,
      'cursor': cursor,
    },
  );

  _ida.Future<List<_ihlkhe0d.WorkoutSyncResult>> pushCommands(
    _isc.UuidValue profileId,
    _isc.UuidValue organizationId,
    List<_i9iiveoe.WorkoutSyncCommand> commands,
  ) => caller.callServerEndpoint<List<_ihlkhe0d.WorkoutSyncResult>>(
    'workoutSync',
    'pushCommands',
    {
      'profileId': profileId,
      'organizationId': organizationId,
      'commands': commands,
    },
  );
}

class Modules {
  Modules(Client client) {
    auth = _iacc.Caller(client);
    authIdp = _iaic.Caller(client);
  }

  late final _iacc.Caller auth;

  late final _iaic.Caller authIdp;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    account = EndpointAccount(this);
    emailIdp = EndpointEmailIdp(this);
    platformAdmin = EndpointPlatformAdmin(this);
    invitations = EndpointInvitations(this);
    memberships = EndpointMemberships(this);
    organizations = EndpointOrganizations(this);
    trainers = EndpointTrainers(this);
    exerciseLibrary = EndpointExerciseLibrary(this);
    teamExecution = EndpointTeamExecution(this);
    teamScheduling = EndpointTeamScheduling(this);
    workoutPlans = EndpointWorkoutPlans(this);
    workoutTemplates = EndpointWorkoutTemplates(this);
    workoutSync = EndpointWorkoutSync(this);
    modules = Modules(this);
  }

  late final EndpointAccount account;

  late final EndpointEmailIdp emailIdp;

  late final EndpointPlatformAdmin platformAdmin;

  late final EndpointInvitations invitations;

  late final EndpointMemberships memberships;

  late final EndpointOrganizations organizations;

  late final EndpointTrainers trainers;

  late final EndpointExerciseLibrary exerciseLibrary;

  late final EndpointTeamExecution teamExecution;

  late final EndpointTeamScheduling teamScheduling;

  late final EndpointWorkoutPlans workoutPlans;

  late final EndpointWorkoutTemplates workoutTemplates;

  late final EndpointWorkoutSync workoutSync;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'account': account,
    'emailIdp': emailIdp,
    'platformAdmin': platformAdmin,
    'invitations': invitations,
    'memberships': memberships,
    'organizations': organizations,
    'trainers': trainers,
    'exerciseLibrary': exerciseLibrary,
    'teamExecution': teamExecution,
    'teamScheduling': teamScheduling,
    'workoutPlans': workoutPlans,
    'workoutTemplates': workoutTemplates,
    'workoutSync': workoutSync,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
    'authIdp': modules.authIdp,
  };
}
