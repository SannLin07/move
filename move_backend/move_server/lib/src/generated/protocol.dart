/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:move_server/src/generated/identity/platform_user_view.dart'
    as _i369q6x6;
import 'package:move_server/src/generated/organizations/invitation_view.dart'
    as _iuvra6qx;
import 'package:move_server/src/generated/organizations/member_view.dart'
    as _ivbc2w1l;
import 'package:move_server/src/generated/organizations/trainer_assignment_view.dart'
    as _i3nnratw;
import 'package:move_server/src/generated/organizations/workspace_view.dart'
    as _i5so0ksz;
import 'package:move_server/src/generated/team_workouts/exercise_category_view.dart'
    as _ivr8a4jx;
import 'package:move_server/src/generated/team_workouts/exercise_view.dart'
    as _i3o96e2z;
import 'package:move_server/src/generated/team_workouts/plan_slot.dart'
    as _iuvjspya;
import 'package:move_server/src/generated/team_workouts/prescription_input.dart'
    as _ifjr0bet;
import 'package:move_server/src/generated/team_workouts/program_view.dart'
    as _iq9lc47p;
import 'package:move_server/src/generated/team_workouts/team_workout_view.dart'
    as _iy6blrc0;
import 'package:move_server/src/generated/team_workouts/workout_publication.dart'
    as _igjkv7ra;
import 'package:move_server/src/generated/workout_sync/workout_sync_command.dart'
    as _i4eu7jfw;
import 'package:move_server/src/generated/workout_sync/workout_sync_result.dart'
    as _i4f5mrm9;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'identity/account_view.dart' as _i07ldj1h;
import 'identity/move_exception.dart' as _ib0wkw9q;
import 'identity/platform_overview.dart' as _iagkxure;
import 'identity/platform_user_view.dart' as _impboc20;
import 'identity/user_profile.dart' as _iesd5erp;
import 'organizations/invitation_status.dart' as _ikwwlf5e;
import 'organizations/invitation_view.dart' as _i4z27muj;
import 'organizations/issued_invitation.dart' as _iib0g5n6;
import 'organizations/member_view.dart' as _ipwy9l4f;
import 'organizations/membership_status.dart' as _ion9hlhw;
import 'organizations/organization.dart' as _is19qswt;
import 'organizations/organization_invitation.dart' as _ivlrvugs;
import 'organizations/organization_kind.dart' as _iqmfk8dv;
import 'organizations/organization_membership.dart' as _izg3i7fj;
import 'organizations/organization_role.dart' as _i6h9plj5;
import 'organizations/organization_settings.dart' as _izk71tr4;
import 'organizations/trainer_assignment_view.dart' as _i98okt86;
import 'organizations/trainer_member_assignment.dart' as _i5k54p1k;
import 'organizations/workspace_view.dart' as _irm5yydf;
import 'team_workouts/exercise.dart' as _ioc16fng;
import 'team_workouts/exercise_category.dart' as _i7xjk3xv;
import 'team_workouts/exercise_category_view.dart' as _iovmkemh;
import 'team_workouts/exercise_view.dart' as _ivhaa6nu;
import 'team_workouts/plan_revision.dart' as _icyr8b1h;
import 'team_workouts/plan_slot.dart' as _i7rh3l8d;
import 'team_workouts/prescription_input.dart' as _iixxcxm7;
import 'team_workouts/prescription_view.dart' as _i15ahg40;
import 'team_workouts/program_view.dart' as _ik5m6rjt;
import 'team_workouts/team_execution_state.dart' as _iyqbdl4h;
import 'team_workouts/team_workout_view.dart' as _ir1auw9d;
import 'team_workouts/template_exercise.dart' as _iq8hglbb;
import 'team_workouts/template_revision.dart' as _iqp53l7r;
import 'team_workouts/workout_plan.dart' as _ihql8iy7;
import 'team_workouts/workout_plan_item.dart' as _iia3wtnm;
import 'team_workouts/workout_plan_version.dart' as _i75tv3qd;
import 'team_workouts/workout_program.dart' as _itr2ofe4;
import 'team_workouts/workout_publication.dart' as _i0fm9y76;
import 'team_workouts/workout_template.dart' as _iuz48jfh;
import 'team_workouts/workout_template_version.dart' as _iszr7dor;
import 'workout_sync/assignment_exercise.dart' as _i7qajenf;
import 'workout_sync/change_event.dart' as _im3w3vk8;
import 'workout_sync/mutation_receipt.dart' as _irrmyq0z;
import 'workout_sync/sync_scope_head.dart' as _iue9o03u;
import 'workout_sync/workout_assignment.dart' as _iq4l1si3;
import 'workout_sync/workout_session.dart' as _icxy8ifv;
import 'workout_sync/workout_set.dart' as _iuelef70;
import 'workout_sync/workout_sync_change.dart' as _i83p8icf;
import 'workout_sync/workout_sync_command.dart' as _ibbdrkck;
import 'workout_sync/workout_sync_page.dart' as _i9xpc5h4;
import 'workout_sync/workout_sync_result.dart' as _ih9sb8u2;
export 'identity/account_view.dart';
export 'identity/move_exception.dart';
export 'identity/platform_overview.dart';
export 'identity/platform_user_view.dart';
export 'identity/user_profile.dart';
export 'organizations/invitation_status.dart';
export 'organizations/invitation_view.dart';
export 'organizations/issued_invitation.dart';
export 'organizations/member_view.dart';
export 'organizations/membership_status.dart';
export 'organizations/organization.dart';
export 'organizations/organization_invitation.dart';
export 'organizations/organization_kind.dart';
export 'organizations/organization_membership.dart';
export 'organizations/organization_role.dart';
export 'organizations/organization_settings.dart';
export 'organizations/trainer_assignment_view.dart';
export 'organizations/trainer_member_assignment.dart';
export 'organizations/workspace_view.dart';
export 'team_workouts/exercise.dart';
export 'team_workouts/exercise_category.dart';
export 'team_workouts/exercise_category_view.dart';
export 'team_workouts/exercise_view.dart';
export 'team_workouts/plan_revision.dart';
export 'team_workouts/plan_slot.dart';
export 'team_workouts/prescription_input.dart';
export 'team_workouts/prescription_view.dart';
export 'team_workouts/program_view.dart';
export 'team_workouts/team_execution_state.dart';
export 'team_workouts/team_workout_view.dart';
export 'team_workouts/template_exercise.dart';
export 'team_workouts/template_revision.dart';
export 'team_workouts/workout_plan.dart';
export 'team_workouts/workout_plan_item.dart';
export 'team_workouts/workout_plan_version.dart';
export 'team_workouts/workout_program.dart';
export 'team_workouts/workout_publication.dart';
export 'team_workouts/workout_template.dart';
export 'team_workouts/workout_template_version.dart';
export 'workout_sync/assignment_exercise.dart';
export 'workout_sync/change_event.dart';
export 'workout_sync/mutation_receipt.dart';
export 'workout_sync/sync_scope_head.dart';
export 'workout_sync/workout_assignment.dart';
export 'workout_sync/workout_session.dart';
export 'workout_sync/workout_set.dart';
export 'workout_sync/workout_sync_change.dart';
export 'workout_sync/workout_sync_command.dart';
export 'workout_sync/workout_sync_page.dart';
export 'workout_sync/workout_sync_result.dart';

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    _isp.TableDefinition(
      name: 'move_assignment_exercise',
      dartName: 'AssignmentExercise',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'position',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'exerciseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'equipment',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mediaUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sets',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'target',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'restSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_assignment_exercise_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_assignment_exercise_fk_1',
          columns: ['assignmentId'],
          referenceTable: 'move_workout_assignment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_assignment_exercise_fk_2',
          columns: ['exerciseId'],
          referenceTable: 'move_exercise',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_assignment_exercise_position',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'position',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_assignment_exercise_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_exercise',
      dartName: 'Exercise',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'equipment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mediaUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'archived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_exercise_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_exercise_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_exercise_fk_2',
          columns: ['categoryId'],
          referenceTable: 'move_exercise_category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_exercise_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_exercise_catalog',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'archived',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_exercise_category',
      dartName: 'ExerciseCategory',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nameKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'archived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_exercise_category_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_exercise_category_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_category_name',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nameKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_organization',
      dartName: 'Organization',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrganizationKind',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'personalOwnerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'logo',
          columnType: _isp.ColumnType.bytea,
          isNullable: true,
          dartType: 'dart:typed_data:ByteData?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_organization_fk_0',
          columns: ['personalOwnerId'],
          referenceTable: 'move_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_org_personal_owner_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'personalOwnerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_organization_invitation',
      dartName: 'OrganizationInvitation',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrganizationRole',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InvitationStatus',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_organization_invitation_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_invite_org_email_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_invite_token_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_invite_email_status',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_organization_membership',
      dartName: 'OrganizationMembership',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrganizationRole',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MembershipStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_organization_membership_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_organization_membership_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'move_user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_membership_org_profile_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_membership_org_id_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_membership_profile_status',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_organization_settings',
      dartName: 'OrganizationSettings',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'planningTimezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'memberInfoVisible',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_organization_settings_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_settings_org_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_sync_scope_head',
      dartName: 'SyncScopeHead',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_sync_scope_head_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_sync_head_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_template_exercise',
      dartName: 'TemplateExercise',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'versionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'exerciseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'position',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'equipment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mediaUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sets',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'target',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'restSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_template_exercise_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_template_exercise_fk_1',
          columns: ['versionId'],
          referenceTable: 'move_workout_template_version',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_template_exercise_fk_2',
          columns: ['exerciseId'],
          referenceTable: 'move_exercise',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_template_exercise_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_template_exercise_position',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'versionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'position',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_trainer_member_assignment',
      dartName: 'TrainerMemberAssignment',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'trainerMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'memberMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_trainer_member_assignment_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_trainer_member_assignment_fk_1',
          columns: ['trainerMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_trainer_member_assignment_fk_2',
          columns: ['memberMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_trainer_assignment_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'trainerMembershipId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'memberMembershipId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'locale',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'planningTimezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'image',
          columnType: _isp.ColumnType.bytea,
          isNullable: true,
          dartType: 'dart:typed_data:ByteData?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_user_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_profile_auth_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_assignment',
      dartName: 'WorkoutAssignment',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'membershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'workoutId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignedByMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'templateVersionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'programId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceSlotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'day',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'planningTimezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timezoneInferred',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'tutorial',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'deleted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_assignment_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_assignment_fk_1',
          columns: ['membershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_assignment_fk_2',
          columns: ['assignedByMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_assignment_fk_3',
          columns: ['templateVersionId'],
          referenceTable: 'move_workout_template_version',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_assignment_fk_4',
          columns: ['programId'],
          referenceTable: 'move_workout_program',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_org_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_org_workout',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'workoutId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_history',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'membershipId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'day',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_program_slot',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'programId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceSlotId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_change_event',
      dartName: 'ChangeEvent',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'workoutId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sequence',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'payload',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_change_event_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_change_event_fk_1',
          columns: ['assignmentId'],
          referenceTable: 'move_workout_assignment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_change_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sequence',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_change_assignment',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'revision',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_mutation_receipt',
      dartName: 'MutationReceipt',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'operationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'requestHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'result',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_mutation_receipt_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_receipt_operation',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'operationId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_plan',
      dartName: 'WorkoutPlan',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'archived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_plan_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_plan_catalog',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'archived',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'title',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_plan_item',
      dartName: 'WorkoutPlanItem',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'versionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'slotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'templateVersionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dayOffset',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'position',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_item_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_item_fk_1',
          columns: ['versionId'],
          referenceTable: 'move_workout_plan_version',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_item_fk_2',
          columns: ['templateVersionId'],
          referenceTable: 'move_workout_template_version',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_plan_item_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_plan_item_position',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'versionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'position',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_plan_item_slot',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'versionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slotId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_plan_version',
      dartName: 'WorkoutPlanVersion',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'number',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_version_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_version_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_plan_version_fk_2',
          columns: ['sourceId'],
          referenceTable: 'move_workout_plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_plan_version_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_plan_version_number',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'number',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_program',
      dartName: 'WorkoutProgram',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'memberMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'planId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'planVersionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'startDay',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'planningTimezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'revision',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_program_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_program_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_program_fk_2',
          columns: ['memberMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_program_fk_3',
          columns: ['planId'],
          referenceTable: 'move_workout_plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_program_fk_4',
          columns: ['planVersionId'],
          referenceTable: 'move_workout_plan_version',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_program_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_program_request',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_program_member',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'memberMembershipId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startDay',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_session',
      dartName: 'WorkoutSession',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'memberMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'restUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'setUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_session_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_session_fk_1',
          columns: ['assignmentId'],
          referenceTable: 'move_workout_assignment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_session_assignment',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignmentId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_session_scope',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_set',
      dartName: 'WorkoutSet',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sessionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'exerciseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'ordinal',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'legacy',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_set_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_set_fk_1',
          columns: ['assignmentId'],
          referenceTable: 'move_workout_assignment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_set_fk_2',
          columns: ['sessionId'],
          referenceTable: 'move_workout_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_set_fk_3',
          columns: ['exerciseId'],
          referenceTable: 'move_assignment_exercise',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_set_ordinal',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'exerciseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ordinal',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_template',
      dartName: 'WorkoutTemplate',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'archived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_template_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_template_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_template_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_template_catalog',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'archived',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'title',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'move_workout_template_version',
      dartName: 'WorkoutTemplateVersion',
      schema: 'public',
      module: 'move',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'organizationId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'authorMembershipId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'number',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_template_version_fk_0',
          columns: ['organizationId'],
          referenceTable: 'move_organization',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_template_version_fk_1',
          columns: ['authorMembershipId'],
          referenceTable: 'move_organization_membership',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'move_workout_template_version_fk_2',
          columns: ['sourceId'],
          referenceTable: 'move_workout_template',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'move_workout_template_version_tenant_id',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organizationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'move_workout_template_version_number',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sourceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'number',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._iacs.Protocol.targetTableDefinitions,
    ..._iais.Protocol.targetTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i07ldj1h.AccountView) {
      return _i07ldj1h.AccountView.fromJson(data) as T;
    }
    if (t == _ib0wkw9q.MoveException) {
      return _ib0wkw9q.MoveException.fromJson(data) as T;
    }
    if (t == _iagkxure.PlatformOverview) {
      return _iagkxure.PlatformOverview.fromJson(data) as T;
    }
    if (t == _impboc20.PlatformUserView) {
      return _impboc20.PlatformUserView.fromJson(data) as T;
    }
    if (t == _iesd5erp.UserProfile) {
      return _iesd5erp.UserProfile.fromJson(data) as T;
    }
    if (t == _ikwwlf5e.InvitationStatus) {
      return _ikwwlf5e.InvitationStatus.fromJson(data) as T;
    }
    if (t == _i4z27muj.InvitationView) {
      return _i4z27muj.InvitationView.fromJson(data) as T;
    }
    if (t == _iib0g5n6.IssuedInvitation) {
      return _iib0g5n6.IssuedInvitation.fromJson(data) as T;
    }
    if (t == _ipwy9l4f.MemberView) {
      return _ipwy9l4f.MemberView.fromJson(data) as T;
    }
    if (t == _ion9hlhw.MembershipStatus) {
      return _ion9hlhw.MembershipStatus.fromJson(data) as T;
    }
    if (t == _is19qswt.Organization) {
      return _is19qswt.Organization.fromJson(data) as T;
    }
    if (t == _ivlrvugs.OrganizationInvitation) {
      return _ivlrvugs.OrganizationInvitation.fromJson(data) as T;
    }
    if (t == _iqmfk8dv.OrganizationKind) {
      return _iqmfk8dv.OrganizationKind.fromJson(data) as T;
    }
    if (t == _izg3i7fj.OrganizationMembership) {
      return _izg3i7fj.OrganizationMembership.fromJson(data) as T;
    }
    if (t == _i6h9plj5.OrganizationRole) {
      return _i6h9plj5.OrganizationRole.fromJson(data) as T;
    }
    if (t == _izk71tr4.OrganizationSettings) {
      return _izk71tr4.OrganizationSettings.fromJson(data) as T;
    }
    if (t == _i98okt86.TrainerAssignmentView) {
      return _i98okt86.TrainerAssignmentView.fromJson(data) as T;
    }
    if (t == _i5k54p1k.TrainerMemberAssignment) {
      return _i5k54p1k.TrainerMemberAssignment.fromJson(data) as T;
    }
    if (t == _irm5yydf.WorkspaceView) {
      return _irm5yydf.WorkspaceView.fromJson(data) as T;
    }
    if (t == _ioc16fng.Exercise) {
      return _ioc16fng.Exercise.fromJson(data) as T;
    }
    if (t == _i7xjk3xv.ExerciseCategory) {
      return _i7xjk3xv.ExerciseCategory.fromJson(data) as T;
    }
    if (t == _iovmkemh.ExerciseCategoryView) {
      return _iovmkemh.ExerciseCategoryView.fromJson(data) as T;
    }
    if (t == _ivhaa6nu.ExerciseView) {
      return _ivhaa6nu.ExerciseView.fromJson(data) as T;
    }
    if (t == _icyr8b1h.PlanRevision) {
      return _icyr8b1h.PlanRevision.fromJson(data) as T;
    }
    if (t == _i7rh3l8d.PlanSlot) {
      return _i7rh3l8d.PlanSlot.fromJson(data) as T;
    }
    if (t == _iixxcxm7.PrescriptionInput) {
      return _iixxcxm7.PrescriptionInput.fromJson(data) as T;
    }
    if (t == _i15ahg40.PrescriptionView) {
      return _i15ahg40.PrescriptionView.fromJson(data) as T;
    }
    if (t == _ik5m6rjt.ProgramView) {
      return _ik5m6rjt.ProgramView.fromJson(data) as T;
    }
    if (t == _iyqbdl4h.TeamExecutionState) {
      return _iyqbdl4h.TeamExecutionState.fromJson(data) as T;
    }
    if (t == _ir1auw9d.TeamWorkoutView) {
      return _ir1auw9d.TeamWorkoutView.fromJson(data) as T;
    }
    if (t == _iq8hglbb.TemplateExercise) {
      return _iq8hglbb.TemplateExercise.fromJson(data) as T;
    }
    if (t == _iqp53l7r.TemplateRevision) {
      return _iqp53l7r.TemplateRevision.fromJson(data) as T;
    }
    if (t == _ihql8iy7.WorkoutPlan) {
      return _ihql8iy7.WorkoutPlan.fromJson(data) as T;
    }
    if (t == _iia3wtnm.WorkoutPlanItem) {
      return _iia3wtnm.WorkoutPlanItem.fromJson(data) as T;
    }
    if (t == _i75tv3qd.WorkoutPlanVersion) {
      return _i75tv3qd.WorkoutPlanVersion.fromJson(data) as T;
    }
    if (t == _itr2ofe4.WorkoutProgram) {
      return _itr2ofe4.WorkoutProgram.fromJson(data) as T;
    }
    if (t == _i0fm9y76.WorkoutPublication) {
      return _i0fm9y76.WorkoutPublication.fromJson(data) as T;
    }
    if (t == _iuz48jfh.WorkoutTemplate) {
      return _iuz48jfh.WorkoutTemplate.fromJson(data) as T;
    }
    if (t == _iszr7dor.WorkoutTemplateVersion) {
      return _iszr7dor.WorkoutTemplateVersion.fromJson(data) as T;
    }
    if (t == _i7qajenf.AssignmentExercise) {
      return _i7qajenf.AssignmentExercise.fromJson(data) as T;
    }
    if (t == _im3w3vk8.ChangeEvent) {
      return _im3w3vk8.ChangeEvent.fromJson(data) as T;
    }
    if (t == _irrmyq0z.MutationReceipt) {
      return _irrmyq0z.MutationReceipt.fromJson(data) as T;
    }
    if (t == _iue9o03u.SyncScopeHead) {
      return _iue9o03u.SyncScopeHead.fromJson(data) as T;
    }
    if (t == _iq4l1si3.WorkoutAssignment) {
      return _iq4l1si3.WorkoutAssignment.fromJson(data) as T;
    }
    if (t == _icxy8ifv.WorkoutSession) {
      return _icxy8ifv.WorkoutSession.fromJson(data) as T;
    }
    if (t == _iuelef70.WorkoutSet) {
      return _iuelef70.WorkoutSet.fromJson(data) as T;
    }
    if (t == _i83p8icf.WorkoutSyncChange) {
      return _i83p8icf.WorkoutSyncChange.fromJson(data) as T;
    }
    if (t == _ibbdrkck.WorkoutSyncCommand) {
      return _ibbdrkck.WorkoutSyncCommand.fromJson(data) as T;
    }
    if (t == _i9xpc5h4.WorkoutSyncPage) {
      return _i9xpc5h4.WorkoutSyncPage.fromJson(data) as T;
    }
    if (t == _ih9sb8u2.WorkoutSyncResult) {
      return _ih9sb8u2.WorkoutSyncResult.fromJson(data) as T;
    }
    if (t == _is.getType<_i07ldj1h.AccountView?>()) {
      return (data != null ? _i07ldj1h.AccountView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib0wkw9q.MoveException?>()) {
      return (data != null ? _ib0wkw9q.MoveException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iagkxure.PlatformOverview?>()) {
      return (data != null ? _iagkxure.PlatformOverview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_impboc20.PlatformUserView?>()) {
      return (data != null ? _impboc20.PlatformUserView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iesd5erp.UserProfile?>()) {
      return (data != null ? _iesd5erp.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikwwlf5e.InvitationStatus?>()) {
      return (data != null ? _ikwwlf5e.InvitationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4z27muj.InvitationView?>()) {
      return (data != null ? _i4z27muj.InvitationView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iib0g5n6.IssuedInvitation?>()) {
      return (data != null ? _iib0g5n6.IssuedInvitation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipwy9l4f.MemberView?>()) {
      return (data != null ? _ipwy9l4f.MemberView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ion9hlhw.MembershipStatus?>()) {
      return (data != null ? _ion9hlhw.MembershipStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_is19qswt.Organization?>()) {
      return (data != null ? _is19qswt.Organization.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivlrvugs.OrganizationInvitation?>()) {
      return (data != null
              ? _ivlrvugs.OrganizationInvitation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqmfk8dv.OrganizationKind?>()) {
      return (data != null ? _iqmfk8dv.OrganizationKind.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izg3i7fj.OrganizationMembership?>()) {
      return (data != null
              ? _izg3i7fj.OrganizationMembership.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6h9plj5.OrganizationRole?>()) {
      return (data != null ? _i6h9plj5.OrganizationRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izk71tr4.OrganizationSettings?>()) {
      return (data != null
              ? _izk71tr4.OrganizationSettings.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i98okt86.TrainerAssignmentView?>()) {
      return (data != null
              ? _i98okt86.TrainerAssignmentView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5k54p1k.TrainerMemberAssignment?>()) {
      return (data != null
              ? _i5k54p1k.TrainerMemberAssignment.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irm5yydf.WorkspaceView?>()) {
      return (data != null ? _irm5yydf.WorkspaceView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioc16fng.Exercise?>()) {
      return (data != null ? _ioc16fng.Exercise.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7xjk3xv.ExerciseCategory?>()) {
      return (data != null ? _i7xjk3xv.ExerciseCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iovmkemh.ExerciseCategoryView?>()) {
      return (data != null
              ? _iovmkemh.ExerciseCategoryView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivhaa6nu.ExerciseView?>()) {
      return (data != null ? _ivhaa6nu.ExerciseView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icyr8b1h.PlanRevision?>()) {
      return (data != null ? _icyr8b1h.PlanRevision.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7rh3l8d.PlanSlot?>()) {
      return (data != null ? _i7rh3l8d.PlanSlot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iixxcxm7.PrescriptionInput?>()) {
      return (data != null ? _iixxcxm7.PrescriptionInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i15ahg40.PrescriptionView?>()) {
      return (data != null ? _i15ahg40.PrescriptionView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ik5m6rjt.ProgramView?>()) {
      return (data != null ? _ik5m6rjt.ProgramView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyqbdl4h.TeamExecutionState?>()) {
      return (data != null ? _iyqbdl4h.TeamExecutionState.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir1auw9d.TeamWorkoutView?>()) {
      return (data != null ? _ir1auw9d.TeamWorkoutView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq8hglbb.TemplateExercise?>()) {
      return (data != null ? _iq8hglbb.TemplateExercise.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqp53l7r.TemplateRevision?>()) {
      return (data != null ? _iqp53l7r.TemplateRevision.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihql8iy7.WorkoutPlan?>()) {
      return (data != null ? _ihql8iy7.WorkoutPlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iia3wtnm.WorkoutPlanItem?>()) {
      return (data != null ? _iia3wtnm.WorkoutPlanItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i75tv3qd.WorkoutPlanVersion?>()) {
      return (data != null ? _i75tv3qd.WorkoutPlanVersion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itr2ofe4.WorkoutProgram?>()) {
      return (data != null ? _itr2ofe4.WorkoutProgram.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0fm9y76.WorkoutPublication?>()) {
      return (data != null ? _i0fm9y76.WorkoutPublication.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iuz48jfh.WorkoutTemplate?>()) {
      return (data != null ? _iuz48jfh.WorkoutTemplate.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iszr7dor.WorkoutTemplateVersion?>()) {
      return (data != null
              ? _iszr7dor.WorkoutTemplateVersion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7qajenf.AssignmentExercise?>()) {
      return (data != null ? _i7qajenf.AssignmentExercise.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im3w3vk8.ChangeEvent?>()) {
      return (data != null ? _im3w3vk8.ChangeEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irrmyq0z.MutationReceipt?>()) {
      return (data != null ? _irrmyq0z.MutationReceipt.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iue9o03u.SyncScopeHead?>()) {
      return (data != null ? _iue9o03u.SyncScopeHead.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq4l1si3.WorkoutAssignment?>()) {
      return (data != null ? _iq4l1si3.WorkoutAssignment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icxy8ifv.WorkoutSession?>()) {
      return (data != null ? _icxy8ifv.WorkoutSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iuelef70.WorkoutSet?>()) {
      return (data != null ? _iuelef70.WorkoutSet.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i83p8icf.WorkoutSyncChange?>()) {
      return (data != null ? _i83p8icf.WorkoutSyncChange.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibbdrkck.WorkoutSyncCommand?>()) {
      return (data != null ? _ibbdrkck.WorkoutSyncCommand.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9xpc5h4.WorkoutSyncPage?>()) {
      return (data != null ? _i9xpc5h4.WorkoutSyncPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih9sb8u2.WorkoutSyncResult?>()) {
      return (data != null ? _ih9sb8u2.WorkoutSyncResult.fromJson(data) : null)
          as T;
    }
    if (t == List<_i7rh3l8d.PlanSlot>) {
      return (data as List)
              .map((e) => deserialize<_i7rh3l8d.PlanSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_i15ahg40.PrescriptionView>) {
      return (data as List)
              .map((e) => deserialize<_i15ahg40.PrescriptionView>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i15ahg40.PrescriptionView>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i15ahg40.PrescriptionView>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i83p8icf.WorkoutSyncChange>) {
      return (data as List)
              .map((e) => deserialize<_i83p8icf.WorkoutSyncChange>(e))
              .toList()
          as T;
    }
    if (t == List<_i5so0ksz.WorkspaceView>) {
      return (data as List)
              .map((e) => deserialize<_i5so0ksz.WorkspaceView>(e))
              .toList()
          as T;
    }
    if (t == List<_i369q6x6.PlatformUserView>) {
      return (data as List)
              .map((e) => deserialize<_i369q6x6.PlatformUserView>(e))
              .toList()
          as T;
    }
    if (t == List<_iuvra6qx.InvitationView>) {
      return (data as List)
              .map((e) => deserialize<_iuvra6qx.InvitationView>(e))
              .toList()
          as T;
    }
    if (t == List<_ivbc2w1l.MemberView>) {
      return (data as List)
              .map((e) => deserialize<_ivbc2w1l.MemberView>(e))
              .toList()
          as T;
    }
    if (t == List<_i3nnratw.TrainerAssignmentView>) {
      return (data as List)
              .map((e) => deserialize<_i3nnratw.TrainerAssignmentView>(e))
              .toList()
          as T;
    }
    if (t == List<_ivr8a4jx.ExerciseCategoryView>) {
      return (data as List)
              .map((e) => deserialize<_ivr8a4jx.ExerciseCategoryView>(e))
              .toList()
          as T;
    }
    if (t == List<_i3o96e2z.ExerciseView>) {
      return (data as List)
              .map((e) => deserialize<_i3o96e2z.ExerciseView>(e))
              .toList()
          as T;
    }
    if (t == List<_iy6blrc0.TeamWorkoutView>) {
      return (data as List)
              .map((e) => deserialize<_iy6blrc0.TeamWorkoutView>(e))
              .toList()
          as T;
    }
    if (t == List<_iq9lc47p.ProgramView>) {
      return (data as List)
              .map((e) => deserialize<_iq9lc47p.ProgramView>(e))
              .toList()
          as T;
    }
    if (t == List<_igjkv7ra.WorkoutPublication>) {
      return (data as List)
              .map((e) => deserialize<_igjkv7ra.WorkoutPublication>(e))
              .toList()
          as T;
    }
    if (t == List<_iuvjspya.PlanSlot>) {
      return (data as List)
              .map((e) => deserialize<_iuvjspya.PlanSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_ifjr0bet.PrescriptionInput>) {
      return (data as List)
              .map((e) => deserialize<_ifjr0bet.PrescriptionInput>(e))
              .toList()
          as T;
    }
    if (t == List<_i4f5mrm9.WorkoutSyncResult>) {
      return (data as List)
              .map((e) => deserialize<_i4f5mrm9.WorkoutSyncResult>(e))
              .toList()
          as T;
    }
    if (t == List<_i4eu7jfw.WorkoutSyncCommand>) {
      return (data as List)
              .map((e) => deserialize<_i4eu7jfw.WorkoutSyncCommand>(e))
              .toList()
          as T;
    }
    try {
      return _iacs.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iais.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i07ldj1h.AccountView => 'AccountView',
      _ib0wkw9q.MoveException => 'MoveException',
      _iagkxure.PlatformOverview => 'PlatformOverview',
      _impboc20.PlatformUserView => 'PlatformUserView',
      _iesd5erp.UserProfile => 'UserProfile',
      _ikwwlf5e.InvitationStatus => 'InvitationStatus',
      _i4z27muj.InvitationView => 'InvitationView',
      _iib0g5n6.IssuedInvitation => 'IssuedInvitation',
      _ipwy9l4f.MemberView => 'MemberView',
      _ion9hlhw.MembershipStatus => 'MembershipStatus',
      _is19qswt.Organization => 'Organization',
      _ivlrvugs.OrganizationInvitation => 'OrganizationInvitation',
      _iqmfk8dv.OrganizationKind => 'OrganizationKind',
      _izg3i7fj.OrganizationMembership => 'OrganizationMembership',
      _i6h9plj5.OrganizationRole => 'OrganizationRole',
      _izk71tr4.OrganizationSettings => 'OrganizationSettings',
      _i98okt86.TrainerAssignmentView => 'TrainerAssignmentView',
      _i5k54p1k.TrainerMemberAssignment => 'TrainerMemberAssignment',
      _irm5yydf.WorkspaceView => 'WorkspaceView',
      _ioc16fng.Exercise => 'Exercise',
      _i7xjk3xv.ExerciseCategory => 'ExerciseCategory',
      _iovmkemh.ExerciseCategoryView => 'ExerciseCategoryView',
      _ivhaa6nu.ExerciseView => 'ExerciseView',
      _icyr8b1h.PlanRevision => 'PlanRevision',
      _i7rh3l8d.PlanSlot => 'PlanSlot',
      _iixxcxm7.PrescriptionInput => 'PrescriptionInput',
      _i15ahg40.PrescriptionView => 'PrescriptionView',
      _ik5m6rjt.ProgramView => 'ProgramView',
      _iyqbdl4h.TeamExecutionState => 'TeamExecutionState',
      _ir1auw9d.TeamWorkoutView => 'TeamWorkoutView',
      _iq8hglbb.TemplateExercise => 'TemplateExercise',
      _iqp53l7r.TemplateRevision => 'TemplateRevision',
      _ihql8iy7.WorkoutPlan => 'WorkoutPlan',
      _iia3wtnm.WorkoutPlanItem => 'WorkoutPlanItem',
      _i75tv3qd.WorkoutPlanVersion => 'WorkoutPlanVersion',
      _itr2ofe4.WorkoutProgram => 'WorkoutProgram',
      _i0fm9y76.WorkoutPublication => 'WorkoutPublication',
      _iuz48jfh.WorkoutTemplate => 'WorkoutTemplate',
      _iszr7dor.WorkoutTemplateVersion => 'WorkoutTemplateVersion',
      _i7qajenf.AssignmentExercise => 'AssignmentExercise',
      _im3w3vk8.ChangeEvent => 'ChangeEvent',
      _irrmyq0z.MutationReceipt => 'MutationReceipt',
      _iue9o03u.SyncScopeHead => 'SyncScopeHead',
      _iq4l1si3.WorkoutAssignment => 'WorkoutAssignment',
      _icxy8ifv.WorkoutSession => 'WorkoutSession',
      _iuelef70.WorkoutSet => 'WorkoutSet',
      _i83p8icf.WorkoutSyncChange => 'WorkoutSyncChange',
      _ibbdrkck.WorkoutSyncCommand => 'WorkoutSyncCommand',
      _i9xpc5h4.WorkoutSyncPage => 'WorkoutSyncPage',
      _ih9sb8u2.WorkoutSyncResult => 'WorkoutSyncResult',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('move.', '');
    }

    switch (data) {
      case _i07ldj1h.AccountView():
        return 'AccountView';
      case _ib0wkw9q.MoveException():
        return 'MoveException';
      case _iagkxure.PlatformOverview():
        return 'PlatformOverview';
      case _impboc20.PlatformUserView():
        return 'PlatformUserView';
      case _iesd5erp.UserProfile():
        return 'UserProfile';
      case _ikwwlf5e.InvitationStatus():
        return 'InvitationStatus';
      case _i4z27muj.InvitationView():
        return 'InvitationView';
      case _iib0g5n6.IssuedInvitation():
        return 'IssuedInvitation';
      case _ipwy9l4f.MemberView():
        return 'MemberView';
      case _ion9hlhw.MembershipStatus():
        return 'MembershipStatus';
      case _is19qswt.Organization():
        return 'Organization';
      case _ivlrvugs.OrganizationInvitation():
        return 'OrganizationInvitation';
      case _iqmfk8dv.OrganizationKind():
        return 'OrganizationKind';
      case _izg3i7fj.OrganizationMembership():
        return 'OrganizationMembership';
      case _i6h9plj5.OrganizationRole():
        return 'OrganizationRole';
      case _izk71tr4.OrganizationSettings():
        return 'OrganizationSettings';
      case _i98okt86.TrainerAssignmentView():
        return 'TrainerAssignmentView';
      case _i5k54p1k.TrainerMemberAssignment():
        return 'TrainerMemberAssignment';
      case _irm5yydf.WorkspaceView():
        return 'WorkspaceView';
      case _ioc16fng.Exercise():
        return 'Exercise';
      case _i7xjk3xv.ExerciseCategory():
        return 'ExerciseCategory';
      case _iovmkemh.ExerciseCategoryView():
        return 'ExerciseCategoryView';
      case _ivhaa6nu.ExerciseView():
        return 'ExerciseView';
      case _icyr8b1h.PlanRevision():
        return 'PlanRevision';
      case _i7rh3l8d.PlanSlot():
        return 'PlanSlot';
      case _iixxcxm7.PrescriptionInput():
        return 'PrescriptionInput';
      case _i15ahg40.PrescriptionView():
        return 'PrescriptionView';
      case _ik5m6rjt.ProgramView():
        return 'ProgramView';
      case _iyqbdl4h.TeamExecutionState():
        return 'TeamExecutionState';
      case _ir1auw9d.TeamWorkoutView():
        return 'TeamWorkoutView';
      case _iq8hglbb.TemplateExercise():
        return 'TemplateExercise';
      case _iqp53l7r.TemplateRevision():
        return 'TemplateRevision';
      case _ihql8iy7.WorkoutPlan():
        return 'WorkoutPlan';
      case _iia3wtnm.WorkoutPlanItem():
        return 'WorkoutPlanItem';
      case _i75tv3qd.WorkoutPlanVersion():
        return 'WorkoutPlanVersion';
      case _itr2ofe4.WorkoutProgram():
        return 'WorkoutProgram';
      case _i0fm9y76.WorkoutPublication():
        return 'WorkoutPublication';
      case _iuz48jfh.WorkoutTemplate():
        return 'WorkoutTemplate';
      case _iszr7dor.WorkoutTemplateVersion():
        return 'WorkoutTemplateVersion';
      case _i7qajenf.AssignmentExercise():
        return 'AssignmentExercise';
      case _im3w3vk8.ChangeEvent():
        return 'ChangeEvent';
      case _irrmyq0z.MutationReceipt():
        return 'MutationReceipt';
      case _iue9o03u.SyncScopeHead():
        return 'SyncScopeHead';
      case _iq4l1si3.WorkoutAssignment():
        return 'WorkoutAssignment';
      case _icxy8ifv.WorkoutSession():
        return 'WorkoutSession';
      case _iuelef70.WorkoutSet():
        return 'WorkoutSet';
      case _i83p8icf.WorkoutSyncChange():
        return 'WorkoutSyncChange';
      case _ibbdrkck.WorkoutSyncCommand():
        return 'WorkoutSyncCommand';
      case _i9xpc5h4.WorkoutSyncPage():
        return 'WorkoutSyncPage';
      case _ih9sb8u2.WorkoutSyncResult():
        return 'WorkoutSyncResult';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccountView') {
      return deserialize<_i07ldj1h.AccountView>(data['data']);
    }
    if (dataClassName == 'MoveException') {
      return deserialize<_ib0wkw9q.MoveException>(data['data']);
    }
    if (dataClassName == 'PlatformOverview') {
      return deserialize<_iagkxure.PlatformOverview>(data['data']);
    }
    if (dataClassName == 'PlatformUserView') {
      return deserialize<_impboc20.PlatformUserView>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_iesd5erp.UserProfile>(data['data']);
    }
    if (dataClassName == 'InvitationStatus') {
      return deserialize<_ikwwlf5e.InvitationStatus>(data['data']);
    }
    if (dataClassName == 'InvitationView') {
      return deserialize<_i4z27muj.InvitationView>(data['data']);
    }
    if (dataClassName == 'IssuedInvitation') {
      return deserialize<_iib0g5n6.IssuedInvitation>(data['data']);
    }
    if (dataClassName == 'MemberView') {
      return deserialize<_ipwy9l4f.MemberView>(data['data']);
    }
    if (dataClassName == 'MembershipStatus') {
      return deserialize<_ion9hlhw.MembershipStatus>(data['data']);
    }
    if (dataClassName == 'Organization') {
      return deserialize<_is19qswt.Organization>(data['data']);
    }
    if (dataClassName == 'OrganizationInvitation') {
      return deserialize<_ivlrvugs.OrganizationInvitation>(data['data']);
    }
    if (dataClassName == 'OrganizationKind') {
      return deserialize<_iqmfk8dv.OrganizationKind>(data['data']);
    }
    if (dataClassName == 'OrganizationMembership') {
      return deserialize<_izg3i7fj.OrganizationMembership>(data['data']);
    }
    if (dataClassName == 'OrganizationRole') {
      return deserialize<_i6h9plj5.OrganizationRole>(data['data']);
    }
    if (dataClassName == 'OrganizationSettings') {
      return deserialize<_izk71tr4.OrganizationSettings>(data['data']);
    }
    if (dataClassName == 'TrainerAssignmentView') {
      return deserialize<_i98okt86.TrainerAssignmentView>(data['data']);
    }
    if (dataClassName == 'TrainerMemberAssignment') {
      return deserialize<_i5k54p1k.TrainerMemberAssignment>(data['data']);
    }
    if (dataClassName == 'WorkspaceView') {
      return deserialize<_irm5yydf.WorkspaceView>(data['data']);
    }
    if (dataClassName == 'Exercise') {
      return deserialize<_ioc16fng.Exercise>(data['data']);
    }
    if (dataClassName == 'ExerciseCategory') {
      return deserialize<_i7xjk3xv.ExerciseCategory>(data['data']);
    }
    if (dataClassName == 'ExerciseCategoryView') {
      return deserialize<_iovmkemh.ExerciseCategoryView>(data['data']);
    }
    if (dataClassName == 'ExerciseView') {
      return deserialize<_ivhaa6nu.ExerciseView>(data['data']);
    }
    if (dataClassName == 'PlanRevision') {
      return deserialize<_icyr8b1h.PlanRevision>(data['data']);
    }
    if (dataClassName == 'PlanSlot') {
      return deserialize<_i7rh3l8d.PlanSlot>(data['data']);
    }
    if (dataClassName == 'PrescriptionInput') {
      return deserialize<_iixxcxm7.PrescriptionInput>(data['data']);
    }
    if (dataClassName == 'PrescriptionView') {
      return deserialize<_i15ahg40.PrescriptionView>(data['data']);
    }
    if (dataClassName == 'ProgramView') {
      return deserialize<_ik5m6rjt.ProgramView>(data['data']);
    }
    if (dataClassName == 'TeamExecutionState') {
      return deserialize<_iyqbdl4h.TeamExecutionState>(data['data']);
    }
    if (dataClassName == 'TeamWorkoutView') {
      return deserialize<_ir1auw9d.TeamWorkoutView>(data['data']);
    }
    if (dataClassName == 'TemplateExercise') {
      return deserialize<_iq8hglbb.TemplateExercise>(data['data']);
    }
    if (dataClassName == 'TemplateRevision') {
      return deserialize<_iqp53l7r.TemplateRevision>(data['data']);
    }
    if (dataClassName == 'WorkoutPlan') {
      return deserialize<_ihql8iy7.WorkoutPlan>(data['data']);
    }
    if (dataClassName == 'WorkoutPlanItem') {
      return deserialize<_iia3wtnm.WorkoutPlanItem>(data['data']);
    }
    if (dataClassName == 'WorkoutPlanVersion') {
      return deserialize<_i75tv3qd.WorkoutPlanVersion>(data['data']);
    }
    if (dataClassName == 'WorkoutProgram') {
      return deserialize<_itr2ofe4.WorkoutProgram>(data['data']);
    }
    if (dataClassName == 'WorkoutPublication') {
      return deserialize<_i0fm9y76.WorkoutPublication>(data['data']);
    }
    if (dataClassName == 'WorkoutTemplate') {
      return deserialize<_iuz48jfh.WorkoutTemplate>(data['data']);
    }
    if (dataClassName == 'WorkoutTemplateVersion') {
      return deserialize<_iszr7dor.WorkoutTemplateVersion>(data['data']);
    }
    if (dataClassName == 'AssignmentExercise') {
      return deserialize<_i7qajenf.AssignmentExercise>(data['data']);
    }
    if (dataClassName == 'ChangeEvent') {
      return deserialize<_im3w3vk8.ChangeEvent>(data['data']);
    }
    if (dataClassName == 'MutationReceipt') {
      return deserialize<_irrmyq0z.MutationReceipt>(data['data']);
    }
    if (dataClassName == 'SyncScopeHead') {
      return deserialize<_iue9o03u.SyncScopeHead>(data['data']);
    }
    if (dataClassName == 'WorkoutAssignment') {
      return deserialize<_iq4l1si3.WorkoutAssignment>(data['data']);
    }
    if (dataClassName == 'WorkoutSession') {
      return deserialize<_icxy8ifv.WorkoutSession>(data['data']);
    }
    if (dataClassName == 'WorkoutSet') {
      return deserialize<_iuelef70.WorkoutSet>(data['data']);
    }
    if (dataClassName == 'WorkoutSyncChange') {
      return deserialize<_i83p8icf.WorkoutSyncChange>(data['data']);
    }
    if (dataClassName == 'WorkoutSyncCommand') {
      return deserialize<_ibbdrkck.WorkoutSyncCommand>(data['data']);
    }
    if (dataClassName == 'WorkoutSyncPage') {
      return deserialize<_i9xpc5h4.WorkoutSyncPage>(data['data']);
    }
    if (dataClassName == 'WorkoutSyncResult') {
      return deserialize<_ih9sb8u2.WorkoutSyncResult>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacs.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iais.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacs.Protocol().registerHostProtocol('move', this);
    _iais.Protocol().registerHostProtocol('move', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iesd5erp.UserProfile:
        return _iesd5erp.UserProfile.t;
      case _is19qswt.Organization:
        return _is19qswt.Organization.t;
      case _ivlrvugs.OrganizationInvitation:
        return _ivlrvugs.OrganizationInvitation.t;
      case _izg3i7fj.OrganizationMembership:
        return _izg3i7fj.OrganizationMembership.t;
      case _izk71tr4.OrganizationSettings:
        return _izk71tr4.OrganizationSettings.t;
      case _i5k54p1k.TrainerMemberAssignment:
        return _i5k54p1k.TrainerMemberAssignment.t;
      case _ioc16fng.Exercise:
        return _ioc16fng.Exercise.t;
      case _i7xjk3xv.ExerciseCategory:
        return _i7xjk3xv.ExerciseCategory.t;
      case _iq8hglbb.TemplateExercise:
        return _iq8hglbb.TemplateExercise.t;
      case _ihql8iy7.WorkoutPlan:
        return _ihql8iy7.WorkoutPlan.t;
      case _iia3wtnm.WorkoutPlanItem:
        return _iia3wtnm.WorkoutPlanItem.t;
      case _i75tv3qd.WorkoutPlanVersion:
        return _i75tv3qd.WorkoutPlanVersion.t;
      case _itr2ofe4.WorkoutProgram:
        return _itr2ofe4.WorkoutProgram.t;
      case _iuz48jfh.WorkoutTemplate:
        return _iuz48jfh.WorkoutTemplate.t;
      case _iszr7dor.WorkoutTemplateVersion:
        return _iszr7dor.WorkoutTemplateVersion.t;
      case _i7qajenf.AssignmentExercise:
        return _i7qajenf.AssignmentExercise.t;
      case _im3w3vk8.ChangeEvent:
        return _im3w3vk8.ChangeEvent.t;
      case _irrmyq0z.MutationReceipt:
        return _irrmyq0z.MutationReceipt.t;
      case _iue9o03u.SyncScopeHead:
        return _iue9o03u.SyncScopeHead.t;
      case _iq4l1si3.WorkoutAssignment:
        return _iq4l1si3.WorkoutAssignment.t;
      case _icxy8ifv.WorkoutSession:
        return _icxy8ifv.WorkoutSession.t;
      case _iuelef70.WorkoutSet:
        return _iuelef70.WorkoutSet.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'move';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
