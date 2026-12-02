import 'package:flutter/material.dart';

import '../../../l10n/localization.dart';
import '../../workspaces/domain/workspace.dart';
import '../../workspaces/presentation/workspace_pages.dart';

class TeamTrainingPage extends StatelessWidget {
  const TeamTrainingPage(this.org, {super.key});
  final String org;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TeamGuard(org, l.teamTraining, (team) {
      final route = '${teamPath(org)}/training';
      return WorkspaceScaffold(
        title: l.teamTraining,
        back: teamPath(org),
        children: [
          WorkspaceLink(
            l.exerciseLibrary,
            Icons.fitness_center_outlined,
            '$route/library',
          ),
          if (team.role != WorkspaceRole.member) ...[
            WorkspaceLink(
              l.workoutTemplates,
              Icons.list_alt_outlined,
              '$route/templates',
            ),
            WorkspaceLink(
              l.workoutPlans,
              Icons.view_timeline_outlined,
              '$route/plans',
            ),
          ],
          WorkspaceLink(
            l.workoutSchedule,
            Icons.event_available_outlined,
            '$route/schedule',
          ),
        ],
      );
    });
  }
}
