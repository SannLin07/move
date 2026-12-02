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
import 'package:move_server/src/generated/organizations/membership_status.dart'
    as _i2620v7a;
import 'package:move_server/src/generated/organizations/organization_role.dart'
    as _i7gnxtro;
import 'package:move_server/src/generated/team_workouts/plan_slot.dart'
    as _iuvjspya;
import 'package:move_server/src/generated/team_workouts/prescription_input.dart'
    as _ifjr0bet;
import 'package:move_server/src/generated/workout_sync/workout_sync_command.dart'
    as _i4eu7jfw;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../identity/account_endpoint.dart' as _ibubtazp;
import '../identity/email_idp_endpoint.dart' as _iohrjebw;
import '../identity/platform_admin_endpoint.dart' as _i7mza2qr;
import '../organizations/invitations_endpoint.dart' as _iwk304i8;
import '../organizations/memberships_endpoint.dart' as _issuhuzw;
import '../organizations/organizations_endpoint.dart' as _ihjtvt91;
import '../organizations/trainers_endpoint.dart' as _i88wkh3l;
import '../team_workouts/exercise_library_endpoint.dart' as _iv1yelpr;
import '../team_workouts/team_execution_endpoint.dart' as _ixrh8er8;
import '../team_workouts/team_scheduling_endpoint.dart' as _iggbevlj;
import '../team_workouts/workout_plans_endpoint.dart' as _ijdipira;
import '../team_workouts/workout_templates_endpoint.dart' as _it4dsxhr;
import '../workout_sync/workout_sync_endpoint.dart' as _i0ecs0va;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'account': _ibubtazp.AccountEndpoint()
        ..initialize(server, 'account', null),
      'emailIdp': _iohrjebw.EmailIdpEndpoint()
        ..initialize(server, 'emailIdp', null),
      'platformAdmin': _i7mza2qr.PlatformAdminEndpoint()
        ..initialize(server, 'platformAdmin', null),
      'invitations': _iwk304i8.InvitationsEndpoint()
        ..initialize(server, 'invitations', null),
      'memberships': _issuhuzw.MembershipsEndpoint()
        ..initialize(server, 'memberships', null),
      'organizations': _ihjtvt91.OrganizationsEndpoint()
        ..initialize(server, 'organizations', null),
      'trainers': _i88wkh3l.TrainersEndpoint()
        ..initialize(server, 'trainers', null),
      'exerciseLibrary': _iv1yelpr.ExerciseLibraryEndpoint()
        ..initialize(server, 'exerciseLibrary', null),
      'teamExecution': _ixrh8er8.TeamExecutionEndpoint()
        ..initialize(server, 'teamExecution', null),
      'teamScheduling': _iggbevlj.TeamSchedulingEndpoint()
        ..initialize(server, 'teamScheduling', null),
      'workoutPlans': _ijdipira.WorkoutPlansEndpoint()
        ..initialize(server, 'workoutPlans', null),
      'workoutTemplates': _it4dsxhr.WorkoutTemplatesEndpoint()
        ..initialize(server, 'workoutTemplates', null),
      'workoutSync': _i0ecs0va.WorkoutSyncEndpoint()
        ..initialize(server, 'workoutSync', null),
    };
    connectors['account'] = _is.EndpointConnector(
      name: 'account',
      endpoint: endpoints['account']!,
      methodConnectors: {
        'getMe': _is.MethodConnector(
          name: 'getMe',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['account'] as _ibubtazp.AccountEndpoint).getMe(
                session,
              ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locale': _is.ParameterDescription(
              name: 'locale',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['account'] as _ibubtazp.AccountEndpoint).updateProfile(
                session,
                params['displayName'],
                params['locale'],
                params['timezone'],
              ),
        ),
        'setProfileImage': _is.MethodConnector(
          name: 'setProfileImage',
          params: {
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['account'] as _ibubtazp.AccountEndpoint)
                  .setProfileImage(session, params['bytes']),
        ),
        'deleteAccount': _is.MethodConnector(
          name: 'deleteAccount',
          params: {
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['account'] as _ibubtazp.AccountEndpoint).deleteAccount(
                session,
                params['password'],
              ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .startRegistration(session, email: params['email']),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .startPasswordReset(session, email: params['email']),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['emailIdp'] as _iohrjebw.EmailIdpEndpoint).hasAccount(
                session,
              ),
        ),
      },
    );
    connectors['platformAdmin'] = _is.EndpointConnector(
      name: 'platformAdmin',
      endpoint: endpoints['platformAdmin']!,
      methodConnectors: {
        'overview': _is.MethodConnector(
          name: 'overview',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['platformAdmin'] as _i7mza2qr.PlatformAdminEndpoint)
                  .overview(session),
        ),
        'listOrganizations': _is.MethodConnector(
          name: 'listOrganizations',
          params: {
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['platformAdmin'] as _i7mza2qr.PlatformAdminEndpoint)
                  .listOrganizations(session, offset: params['offset']),
        ),
        'deactivateOrganization': _is.MethodConnector(
          name: 'deactivateOrganization',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['platformAdmin'] as _i7mza2qr.PlatformAdminEndpoint)
                  .deactivateOrganization(session, params['organizationId']),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['platformAdmin'] as _i7mza2qr.PlatformAdminEndpoint)
                  .listUsers(session, offset: params['offset']),
        ),
        'setUserBlocked': _is.MethodConnector(
          name: 'setUserBlocked',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'blocked': _is.ParameterDescription(
              name: 'blocked',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['platformAdmin'] as _i7mza2qr.PlatformAdminEndpoint)
                  .setUserBlocked(
                    session,
                    params['authUserId'],
                    params['blocked'],
                  ),
        ),
      },
    );
    connectors['invitations'] = _is.EndpointConnector(
      name: 'invitations',
      endpoint: endpoints['invitations']!,
      methodConnectors: {
        'invite': _is.MethodConnector(
          name: 'invite',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i7gnxtro.OrganizationRole>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .invite(
                    session,
                    params['organizationId'],
                    params['email'],
                    params['role'],
                  ),
        ),
        'resend': _is.MethodConnector(
          name: 'resend',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .resend(
                    session,
                    params['organizationId'],
                    params['invitationId'],
                  ),
        ),
        'listInvitations': _is.MethodConnector(
          name: 'listInvitations',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .listInvitations(
                    session,
                    params['organizationId'],
                    offset: params['offset'],
                  ),
        ),
        'listIncoming': _is.MethodConnector(
          name: 'listIncoming',
          params: {
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .listIncoming(session, offset: params['offset']),
        ),
        'cancel': _is.MethodConnector(
          name: 'cancel',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .cancel(
                    session,
                    params['organizationId'],
                    params['invitationId'],
                  ),
        ),
        'accept': _is.MethodConnector(
          name: 'accept',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .accept(session, params['organizationId'], params['token']),
        ),
        'reject': _is.MethodConnector(
          name: 'reject',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['invitations'] as _iwk304i8.InvitationsEndpoint)
                  .reject(
                    session,
                    params['organizationId'],
                    params['invitationId'],
                  ),
        ),
      },
    );
    connectors['memberships'] = _is.EndpointConnector(
      name: 'memberships',
      endpoint: endpoints['memberships']!,
      methodConnectors: {
        'listMembers': _is.MethodConnector(
          name: 'listMembers',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['memberships'] as _issuhuzw.MembershipsEndpoint)
                  .listMembers(
                    session,
                    params['organizationId'],
                    offset: params['offset'],
                  ),
        ),
        'changeRole': _is.MethodConnector(
          name: 'changeRole',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'membershipId': _is.ParameterDescription(
              name: 'membershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i7gnxtro.OrganizationRole>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['memberships'] as _issuhuzw.MembershipsEndpoint)
                  .changeRole(
                    session,
                    params['organizationId'],
                    params['membershipId'],
                    params['role'],
                  ),
        ),
        'setStatus': _is.MethodConnector(
          name: 'setStatus',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'membershipId': _is.ParameterDescription(
              name: 'membershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i2620v7a.MembershipStatus>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['memberships'] as _issuhuzw.MembershipsEndpoint)
                  .setStatus(
                    session,
                    params['organizationId'],
                    params['membershipId'],
                    params['status'],
                  ),
        ),
      },
    );
    connectors['organizations'] = _is.EndpointConnector(
      name: 'organizations',
      endpoint: endpoints['organizations']!,
      methodConnectors: {
        'listWorkspaces': _is.MethodConnector(
          name: 'listWorkspaces',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .listWorkspaces(session),
        ),
        'getWorkspace': _is.MethodConnector(
          name: 'getWorkspace',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .getWorkspace(session, params['organizationId']),
        ),
        'createOrganization': _is.MethodConnector(
          name: 'createOrganization',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .createOrganization(
                    session,
                    params['name'],
                    params['description'],
                    params['timezone'],
                  ),
        ),
        'updateOrganization': _is.MethodConnector(
          name: 'updateOrganization',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'memberInfoVisible': _is.ParameterDescription(
              name: 'memberInfoVisible',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .updateOrganization(
                    session,
                    params['organizationId'],
                    params['name'],
                    params['description'],
                    params['timezone'],
                    params['memberInfoVisible'],
                  ),
        ),
        'setLogo': _is.MethodConnector(
          name: 'setLogo',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .setLogo(session, params['organizationId'], params['bytes']),
        ),
        'deactivateOrganization': _is.MethodConnector(
          name: 'deactivateOrganization',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['organizations'] as _ihjtvt91.OrganizationsEndpoint)
                  .deactivateOrganization(session, params['organizationId']),
        ),
      },
    );
    connectors['trainers'] = _is.EndpointConnector(
      name: 'trainers',
      endpoint: endpoints['trainers']!,
      methodConnectors: {
        'listAssignments': _is.MethodConnector(
          name: 'listAssignments',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['trainers'] as _i88wkh3l.TrainersEndpoint)
                  .listAssignments(
                    session,
                    params['organizationId'],
                    offset: params['offset'],
                  ),
        ),
        'assignMember': _is.MethodConnector(
          name: 'assignMember',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'trainerMembershipId': _is.ParameterDescription(
              name: 'trainerMembershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberMembershipId': _is.ParameterDescription(
              name: 'memberMembershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['trainers'] as _i88wkh3l.TrainersEndpoint)
                  .assignMember(
                    session,
                    params['organizationId'],
                    params['trainerMembershipId'],
                    params['memberMembershipId'],
                  ),
        ),
        'removeAssignment': _is.MethodConnector(
          name: 'removeAssignment',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'trainerMembershipId': _is.ParameterDescription(
              name: 'trainerMembershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberMembershipId': _is.ParameterDescription(
              name: 'memberMembershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['trainers'] as _i88wkh3l.TrainersEndpoint)
                  .removeAssignment(
                    session,
                    params['organizationId'],
                    params['trainerMembershipId'],
                    params['memberMembershipId'],
                  ),
        ),
        'listAssignedMembers': _is.MethodConnector(
          name: 'listAssignedMembers',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['trainers'] as _i88wkh3l.TrainersEndpoint)
                  .listAssignedMembers(
                    session,
                    params['organizationId'],
                    offset: params['offset'],
                  ),
        ),
        'getAssignedMember': _is.MethodConnector(
          name: 'getAssignedMember',
          params: {
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberMembershipId': _is.ParameterDescription(
              name: 'memberMembershipId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['trainers'] as _i88wkh3l.TrainersEndpoint)
                  .getAssignedMember(
                    session,
                    params['organizationId'],
                    params['memberMembershipId'],
                  ),
        ),
      },
    );
    connectors['exerciseLibrary'] = _is.EndpointConnector(
      name: 'exerciseLibrary',
      endpoint: endpoints['exerciseLibrary']!,
      methodConnectors: {
        'listCategories': _is.MethodConnector(
          name: 'listCategories',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'includeArchived': _is.ParameterDescription(
              name: 'includeArchived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['exerciseLibrary']
                      as _iv1yelpr.ExerciseLibraryEndpoint)
                  .listCategories(
                    session,
                    params['org'],
                    includeArchived: params['includeArchived'],
                    offset: params['offset'],
                  ),
        ),
        'saveCategory': _is.MethodConnector(
          name: 'saveCategory',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'archived': _is.ParameterDescription(
              name: 'archived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['exerciseLibrary']
                      as _iv1yelpr.ExerciseLibraryEndpoint)
                  .saveCategory(
                    session,
                    params['org'],
                    params['id'],
                    params['expectedRevision'],
                    params['name'],
                    params['archived'],
                  ),
        ),
        'listExercises': _is.MethodConnector(
          name: 'listExercises',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'includeArchived': _is.ParameterDescription(
              name: 'includeArchived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['exerciseLibrary']
                      as _iv1yelpr.ExerciseLibraryEndpoint)
                  .listExercises(
                    session,
                    params['org'],
                    categoryId: params['categoryId'],
                    includeArchived: params['includeArchived'],
                    offset: params['offset'],
                  ),
        ),
        'saveExercise': _is.MethodConnector(
          name: 'saveExercise',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'expectedRevision': _is.ParameterDescription(
              name: 'expectedRevision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'instructions': _is.ParameterDescription(
              name: 'instructions',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'equipment': _is.ParameterDescription(
              name: 'equipment',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mediaUrl': _is.ParameterDescription(
              name: 'mediaUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'archived': _is.ParameterDescription(
              name: 'archived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['exerciseLibrary']
                      as _iv1yelpr.ExerciseLibraryEndpoint)
                  .saveExercise(
                    session,
                    params['org'],
                    params['id'],
                    params['expectedRevision'],
                    params['categoryId'],
                    params['name'],
                    params['instructions'],
                    params['equipment'],
                    params['mediaUrl'],
                    params['archived'],
                  ),
        ),
      },
    );
    connectors['teamExecution'] = _is.EndpointConnector(
      name: 'teamExecution',
      endpoint: endpoints['teamExecution']!,
      methodConnectors: {
        'openWorkout': _is.MethodConnector(
          name: 'openWorkout',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamExecution'] as _ixrh8er8.TeamExecutionEndpoint)
                  .openWorkout(session, params['org'], params['id']),
        ),
        'saveProgress': _is.MethodConnector(
          name: 'saveProgress',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'payload': _is.ParameterDescription(
              name: 'payload',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamExecution'] as _ixrh8er8.TeamExecutionEndpoint)
                  .saveProgress(
                    session,
                    params['org'],
                    params['id'],
                    params['revision'],
                    params['payload'],
                  ),
        ),
      },
    );
    connectors['teamScheduling'] = _is.EndpointConnector(
      name: 'teamScheduling',
      endpoint: endpoints['teamScheduling']!,
      methodConnectors: {
        'listCoachingMembers': _is.MethodConnector(
          name: 'listCoachingMembers',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .listCoachingMembers(
                    session,
                    params['org'],
                    offset: params['offset'],
                  ),
        ),
        'listSchedule': _is.MethodConnector(
          name: 'listSchedule',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'upcoming': _is.ParameterDescription(
              name: 'upcoming',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .listSchedule(
                    session,
                    params['org'],
                    params['memberId'],
                    upcoming: params['upcoming'],
                    offset: params['offset'],
                  ),
        ),
        'scheduledWorkout': _is.MethodConnector(
          name: 'scheduledWorkout',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .scheduledWorkout(session, params['org'], params['id']),
        ),
        'scheduleWorkout': _is.MethodConnector(
          name: 'scheduleWorkout',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'versionId': _is.ParameterDescription(
              name: 'versionId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'day': _is.ParameterDescription(
              name: 'day',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .scheduleWorkout(
                    session,
                    params['org'],
                    params['memberId'],
                    params['versionId'],
                    params['day'],
                    params['requestId'],
                  ),
        ),
        'reviseSchedule': _is.MethodConnector(
          name: 'reviseSchedule',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newDay': _is.ParameterDescription(
              name: 'newDay',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .reviseSchedule(
                    session,
                    params['org'],
                    params['id'],
                    params['revision'],
                    params['newDay'],
                  ),
        ),
        'listPrograms': _is.MethodConnector(
          name: 'listPrograms',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .listPrograms(
                    session,
                    params['org'],
                    params['memberId'],
                    offset: params['offset'],
                  ),
        ),
        'assignPlan': _is.MethodConnector(
          name: 'assignPlan',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'versionId': _is.ParameterDescription(
              name: 'versionId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'startDay': _is.ParameterDescription(
              name: 'startDay',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .assignPlan(
                    session,
                    params['org'],
                    params['memberId'],
                    params['versionId'],
                    params['startDay'],
                    params['requestId'],
                  ),
        ),
        'updateProgram': _is.MethodConnector(
          name: 'updateProgram',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'revision': _is.ParameterDescription(
              name: 'revision',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['teamScheduling'] as _iggbevlj.TeamSchedulingEndpoint)
                  .updateProgram(
                    session,
                    params['org'],
                    params['id'],
                    params['revision'],
                  ),
        ),
      },
    );
    connectors['workoutPlans'] = _is.EndpointConnector(
      name: 'workoutPlans',
      endpoint: endpoints['workoutPlans']!,
      methodConnectors: {
        'listPlans': _is.MethodConnector(
          name: 'listPlans',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'includeArchived': _is.ParameterDescription(
              name: 'includeArchived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutPlans'] as _ijdipira.WorkoutPlansEndpoint)
                  .listPlans(
                    session,
                    params['org'],
                    includeArchived: params['includeArchived'],
                    offset: params['offset'],
                  ),
        ),
        'planHistory': _is.MethodConnector(
          name: 'planHistory',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutPlans'] as _ijdipira.WorkoutPlansEndpoint)
                  .planHistory(
                    session,
                    params['org'],
                    params['planId'],
                    offset: params['offset'],
                  ),
        ),
        'planDetails': _is.MethodConnector(
          name: 'planDetails',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'versionId': _is.ParameterDescription(
              name: 'versionId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutPlans'] as _ijdipira.WorkoutPlansEndpoint)
                  .planDetails(session, params['org'], params['versionId']),
        ),
        'publishPlan': _is.MethodConnector(
          name: 'publishPlan',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'slots': _is.ParameterDescription(
              name: 'slots',
              type: _is.getType<List<_iuvjspya.PlanSlot>>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutPlans'] as _ijdipira.WorkoutPlansEndpoint)
                  .publishPlan(
                    session,
                    params['org'],
                    params['planId'],
                    params['expectedVersion'],
                    params['title'],
                    params['notes'],
                    params['slots'],
                  ),
        ),
        'archivePlan': _is.MethodConnector(
          name: 'archivePlan',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'version': _is.ParameterDescription(
              name: 'version',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'archived': _is.ParameterDescription(
              name: 'archived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutPlans'] as _ijdipira.WorkoutPlansEndpoint)
                  .archivePlan(
                    session,
                    params['org'],
                    params['id'],
                    params['version'],
                    params['archived'],
                  ),
        ),
      },
    );
    connectors['workoutTemplates'] = _is.EndpointConnector(
      name: 'workoutTemplates',
      endpoint: endpoints['workoutTemplates']!,
      methodConnectors: {
        'listTemplates': _is.MethodConnector(
          name: 'listTemplates',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'includeArchived': _is.ParameterDescription(
              name: 'includeArchived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutTemplates']
                      as _it4dsxhr.WorkoutTemplatesEndpoint)
                  .listTemplates(
                    session,
                    params['org'],
                    includeArchived: params['includeArchived'],
                    offset: params['offset'],
                  ),
        ),
        'templateHistory': _is.MethodConnector(
          name: 'templateHistory',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'templateId': _is.ParameterDescription(
              name: 'templateId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutTemplates']
                      as _it4dsxhr.WorkoutTemplatesEndpoint)
                  .templateHistory(
                    session,
                    params['org'],
                    params['templateId'],
                    offset: params['offset'],
                  ),
        ),
        'templateDetails': _is.MethodConnector(
          name: 'templateDetails',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'versionId': _is.ParameterDescription(
              name: 'versionId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutTemplates']
                      as _it4dsxhr.WorkoutTemplatesEndpoint)
                  .templateDetails(session, params['org'], params['versionId']),
        ),
        'publishTemplate': _is.MethodConnector(
          name: 'publishTemplate',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'templateId': _is.ParameterDescription(
              name: 'templateId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'exercises': _is.ParameterDescription(
              name: 'exercises',
              type: _is.getType<List<_ifjr0bet.PrescriptionInput>>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutTemplates']
                      as _it4dsxhr.WorkoutTemplatesEndpoint)
                  .publishTemplate(
                    session,
                    params['org'],
                    params['templateId'],
                    params['expectedVersion'],
                    params['title'],
                    params['notes'],
                    params['exercises'],
                  ),
        ),
        'archiveTemplate': _is.MethodConnector(
          name: 'archiveTemplate',
          params: {
            'org': _is.ParameterDescription(
              name: 'org',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'version': _is.ParameterDescription(
              name: 'version',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'archived': _is.ParameterDescription(
              name: 'archived',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutTemplates']
                      as _it4dsxhr.WorkoutTemplatesEndpoint)
                  .archiveTemplate(
                    session,
                    params['org'],
                    params['id'],
                    params['version'],
                    params['archived'],
                  ),
        ),
      },
    );
    connectors['workoutSync'] = _is.EndpointConnector(
      name: 'workoutSync',
      endpoint: endpoints['workoutSync']!,
      methodConnectors: {
        'pullChanges': _is.MethodConnector(
          name: 'pullChanges',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'cursor': _is.ParameterDescription(
              name: 'cursor',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutSync'] as _i0ecs0va.WorkoutSyncEndpoint)
                  .pullChanges(
                    session,
                    params['profileId'],
                    params['organizationId'],
                    params['cursor'],
                  ),
        ),
        'pushCommands': _is.MethodConnector(
          name: 'pushCommands',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'organizationId': _is.ParameterDescription(
              name: 'organizationId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'commands': _is.ParameterDescription(
              name: 'commands',
              type: _is.getType<List<_i4eu7jfw.WorkoutSyncCommand>>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['workoutSync'] as _i0ecs0va.WorkoutSyncEndpoint)
                  .pushCommands(
                    session,
                    params['profileId'],
                    params['organizationId'],
                    params['commands'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeEndpoints(server);
  }
}
