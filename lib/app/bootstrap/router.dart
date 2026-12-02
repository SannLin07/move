import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/account/presentation/account_page.dart';
import '../../features/account/presentation/auth_page.dart';
import '../../features/personal_sync/presentation/personal_sync_page.dart';
import '../../features/team_training/presentation/exercise_library_page.dart';
import '../../features/team_training/presentation/publication_library_page.dart';
import '../../features/team_training/presentation/team_training_page.dart';
import '../../features/team_training/presentation/training_schedule_page.dart';
import '../../features/workspaces/presentation/invitation_pages.dart';
import '../../features/workspaces/presentation/member_pages.dart';
import '../../features/workspaces/presentation/organization_form.dart';
import '../../features/workspaces/presentation/platform_page.dart';
import '../../features/workspaces/presentation/trainer_page.dart';
import '../../features/workspaces/presentation/workspace_pages.dart';
import '../../l10n/localization.dart';

GoRouter moveRouter(
  Widget Function(int selectedTab) personal,
  WidgetBuilder synced,
) => GoRouter(
  errorBuilder: (context, _) => WorkspaceScaffold(
    title: context.l10n.workspaces,
    children: [Text(context.l10n.invalidLink)],
  ),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => shell,
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, state) =>
                  personal(state.uri.queryParameters['tab'] == 'plan' ? 1 : 0),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/workspaces',
              builder: (_, _) => const WorkspaceHome(),
              routes: [
                GoRoute(
                  path: 'personal',
                  builder: (_, _) => const PersonalSyncPage(),
                  routes: [
                    GoRoute(
                      path: 'workouts',
                      builder: (context, _) => synced(context),
                    ),
                  ],
                ),
                GoRoute(path: 'sign-in', builder: (_, _) => const AuthPage()),
                GoRoute(
                  path: 'account',
                  builder: (_, _) => const AccountPage(),
                ),
                GoRoute(
                  path: 'inbox',
                  builder: (_, _) => const IncomingInvitationsPage(),
                ),
                GoRoute(path: 'admin', builder: (_, _) => const PlatformPage()),
                GoRoute(
                  path: 'new',
                  builder: (_, _) => const OrganizationPage(),
                ),
                GoRoute(
                  path: 'team/:organizationId',
                  builder: (_, state) =>
                      TeamOverview(_team(state), key: ValueKey(_team(state))),
                  routes: [
                    GoRoute(
                      path: 'training',
                      builder: (_, state) => TeamTrainingPage(
                        _team(state),
                        key: ValueKey(_team(state)),
                      ),
                      routes: [
                        GoRoute(
                          path: 'library',
                          builder: (_, state) => ExerciseLibraryPage(
                            _team(state),
                            key: ValueKey(_team(state)),
                          ),
                        ),
                        GoRoute(
                          path: 'templates',
                          builder: (_, state) => PublicationLibraryPage(
                            _team(state),
                            plans: false,
                            key: ValueKey(_team(state)),
                          ),
                        ),
                        GoRoute(
                          path: 'plans',
                          builder: (_, state) => PublicationLibraryPage(
                            _team(state),
                            plans: true,
                            key: ValueKey(_team(state)),
                          ),
                        ),
                        GoRoute(
                          path: 'schedule',
                          builder: (_, state) => TrainingSchedulePage(
                            _team(state),
                            memberId: state.uri.queryParameters['member'],
                          ),
                        ),
                      ],
                    ),
                    GoRoute(
                      path: 'settings',
                      builder: (_, state) => OrganizationPage(
                        id: _team(state),
                        key: ValueKey(_team(state)),
                      ),
                    ),
                    GoRoute(
                      path: 'members',
                      builder: (_, state) => MembersPage(
                        _team(state),
                        key: ValueKey(_team(state)),
                      ),
                    ),
                    GoRoute(
                      path: 'trainers',
                      builder: (_, state) => TrainersPage(
                        _team(state),
                        key: ValueKey(_team(state)),
                      ),
                    ),
                    GoRoute(
                      path: 'invitations',
                      builder: (_, state) => OrganizationInvitationsPage(
                        _team(state),
                        key: ValueKey(_team(state)),
                      ),
                    ),
                    GoRoute(
                      path: 'assigned/:memberId',
                      builder: (_, state) => AssignedMemberPage(
                        _team(state),
                        state.pathParameters['memberId']!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

String _team(GoRouterState state) => state.pathParameters['organizationId']!;
