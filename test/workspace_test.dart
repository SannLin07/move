import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:move/assistant/workout_assistant.dart';
import 'package:move/features/account/data/remote_account.dart';
import 'package:move/features/account/domain/account.dart';
import 'package:move/features/workspaces/data/remote_workspaces.dart';
import 'package:move/features/workspaces/domain/workspace.dart';
import 'package:move/main.dart';

import 'memory_store.dart';

void main() {
  testWidgets('guest can switch from offline workouts to sign in and back', (
    tester,
  ) async {
    await _boot(tester);
    await tester.tap(find.byTooltip('Workspaces'));
    await tester.pumpAndSettle();
    expect(find.text('Personal workouts on this device'), findsOneWidget);
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Reset password'), findsOneWidget);
    await tester.tap(find.byTooltip('Back').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Personal workouts on this device'));
    await tester.pumpAndSettle();
    expect(find.text('Analyze workout content'), findsOneWidget);
  });

  testWidgets('workspace switcher gives each team its membership navigation', (
    tester,
  ) async {
    await _boot(tester, role: WorkspaceRole.owner);
    await tester.tap(find.byTooltip('Workspaces'));
    await tester.pumpAndSettle();
    expect(find.text('Create organization'), findsOneWidget);
    await tester.tap(find.text('Owner team'));
    await tester.pumpAndSettle();
    expect(find.text('Organization settings'), findsOneWidget);
    await tester.tap(find.byTooltip('Back').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Trainer team'));
    await tester.pumpAndSettle();
    expect(find.text('Organization settings'), findsNothing);
    expect(find.text('Assigned members'), findsOneWidget);
    await tester.tap(find.text('Assigned athlete'));
    await tester.pumpAndSettle();
    expect(find.text('athlete@example.test'), findsOneWidget);
    await tester.tap(find.byTooltip('Back').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open personal workouts'));
    await tester.pumpAndSettle();
    expect(find.text('Analyze workout content'), findsOneWidget);
  });

  testWidgets('restored profile locale is applied to workspace navigation', (
    tester,
  ) async {
    await _boot(tester, role: WorkspaceRole.owner, locale: 'my');
    final title = find.byIcon(Icons.groups_outlined);
    await tester.tap(title.first);
    await tester.pumpAndSettle();
    final scaffold = find.byType(Scaffold).last;
    expect(Localizations.localeOf(tester.element(scaffold)).languageCode, 'my');
    expect(find.text('Workspaces'), findsNothing);
  });
}

Future<void> _boot(
  WidgetTester tester, {
  WorkspaceRole? role,
  String locale = 'en',
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        accountRepositoryProvider.overrideWithValue(
          _AccountRepository(
            role == null
                ? null
                : Account(
                    id: 'account',
                    email: 'athlete@example.test',
                    name: 'Athlete',
                    locale: locale,
                    timezone: 'UTC',
                    isAdmin: false,
                  ),
          ),
        ),
        workspaceRepositoryProvider.overrideWithValue(_WorkspaceRepository()),
      ],
      child: MoveApp(
        store: MemoryStore(),
        assistant: WorkoutAssistant(),
        now: () => DateTime(2026, 11, 29),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _AccountRepository implements AccountRepository {
  _AccountRepository(this.account);
  final Account? account;

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<Account?> restore() async => account;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _WorkspaceRepository implements WorkspaceRepository {
  static const athlete = Member(
    'athlete',
    'Assigned athlete',
    'athlete@example.test',
    WorkspaceRole.member,
    MemberStatus.active,
  );
  static const teams = [
    Workspace(
      id: 'owner',
      name: 'Owner team',
      description: '',
      timezone: 'UTC',
      personal: false,
      active: true,
      memberInfoVisible: true,
      role: WorkspaceRole.owner,
    ),
    Workspace(
      id: 'trainer',
      name: 'Trainer team',
      description: '',
      timezone: 'UTC',
      personal: false,
      active: true,
      memberInfoVisible: true,
      role: WorkspaceRole.trainer,
    ),
  ];

  @override
  Future<List<Workspace>> list() async => teams;

  @override
  Future<Workspace> get(String id) async =>
      teams.singleWhere((team) => team.id == id);

  @override
  Future<List<Member>> members(
    String id,
    int offset, {
    bool assigned = false,
  }) async {
    expect(assigned, isTrue);
    return [athlete];
  }

  @override
  Future<Member> assignedMember(String id, String memberId) async {
    expect((id, memberId), ('trainer', 'athlete'));
    return athlete;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
