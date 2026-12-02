import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:uuid/uuid.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../../workspaces/domain/workspace.dart';
import '../../workspaces/presentation/workspace_pages.dart';
import '../data/team_training_repository.dart';
import 'training_components.dart';
import 'training_workout_page.dart';

class TrainingSchedulePage extends ConsumerWidget {
  const TrainingSchedulePage(this.org, {this.memberId, super.key});
  final String org;
  final String? memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TeamGuard(
    org,
    context.l10n.workoutSchedule,
    (team) => _Schedule(
      team,
      ref.watch(teamTrainingProvider),
      initialMember: memberId,
      key: ValueKey((org, memberId, team.membershipId)),
    ),
  );
}

class _Schedule extends StatefulWidget {
  const _Schedule(this.team, this.repository, {this.initialMember, super.key});
  final Workspace team;
  final TeamTrainingRepository repository;
  final String? initialMember;

  @override
  State<_Schedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<_Schedule> {
  late String? _member = _coach ? widget.initialMember : null;
  String? _memberName;
  bool _upcoming = true;
  bool _programs = false;
  bool _updating = false;
  Object? _error;
  int _revision = 0;

  String get _org => widget.team.id;
  bool get _coach => widget.team.role != WorkspaceRole.member;
  TeamTrainingRepository get _repo => widget.repository;

  Future<void> _chooseMember() async {
    final selection = await chooseTrainingItem(
      context,
      context.l10n.chooseMember,
      (offset) => _repo.members(_org, offset),
      (member) => member.displayName,
    );
    if (!mounted || selection == null) return;
    setState(() {
      _member = selection.membershipId.toString();
      _memberName = selection.displayName;
      _error = null;
      _revision++;
    });
  }

  Future<void> _new({required bool program}) async {
    final member = _member;
    if (member == null) return;
    final saved = await openTrainingPage<bool>(
      context,
      _ScheduleForm(widget.team, _repo, member, _memberName, program: program),
    );
    if (!mounted || saved != true) return;
    setState(() {
      _programs = program;
      _revision++;
    });
    showNotice(context, context.l10n.saved);
  }

  Future<void> _update(api.ProgramView program) async {
    final l = context.l10n;
    if (_updating ||
        !await confirmAction(context, l.updateProgram, l.updateProgramBody) ||
        !mounted) {
      return;
    }
    setState(() {
      _updating = true;
      _error = null;
    });
    try {
      await _repo.updateProgram(_org, program);
      if (mounted) {
        setState(() => _revision++);
        showNotice(context, l.saved);
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _updating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final hasMember = !_coach || _member != null;
    return WorkspaceScaffold(
      title: l.workoutSchedule,
      back: '${teamPath(_org)}/training',
      children: [
        if (_coach)
          OutlinedButton.icon(
            onPressed: _updating ? null : _chooseMember,
            icon: const Icon(Icons.people_outline),
            label: Text(_memberName ?? l.chooseMember),
          ),
        if (hasMember) ...[
          if (_coach)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton(
                  onPressed: _updating ? null : () => _new(program: false),
                  child: Text(l.scheduleWorkout),
                ),
                OutlinedButton(
                  onPressed: _updating ? null : () => _new(program: true),
                  child: Text(l.assignWorkoutPlan),
                ),
              ],
            ),
          if (_error case final Object error)
            InlineError(failureText(context, error)),
          if (_updating) const LoadingPanel(),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(l.workoutSchedule),
                selected: !_programs,
                onSelected: (_) => setState(() => _programs = false),
              ),
              ChoiceChip(
                label: Text(l.coachingPrograms),
                selected: _programs,
                onSelected: (_) => setState(() => _programs = true),
              ),
            ],
          ),
          if (_programs)
            PagedRows<api.ProgramView>(
              revision: _revision,
              empty: l.trainingEmpty,
              load: (offset) => _repo.programs(_org, _member, offset),
              row: (program) => Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      program.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '${publicationVersion(context, program.version)} · ${program.startDay}',
                    ),
                    Text(program.planningTimezone),
                    if (program.editable &&
                        program.latestVersion > program.version)
                      TextButton(
                        onPressed: _updating ? null : () => _update(program),
                        child: Text(l.updateProgram),
                      ),
                  ],
                ),
              ),
            )
          else ...[
            SwitchListTile(
              value: _upcoming,
              title: Text(_upcoming ? l.upcomingTraining : l.allTrainingDates),
              onChanged: (value) => setState(() {
                _upcoming = value;
                _revision++;
              }),
            ),
            PagedRows<api.TeamWorkoutView>(
              revision: _revision,
              empty: l.trainingEmpty,
              load: (offset) =>
                  _repo.schedule(_org, _member, offset, _upcoming),
              row: (workout) => Card(
                child: ListTile(
                  leading: Icon(
                    workout.status == 'restDay'
                        ? Icons.nights_stay_outlined
                        : Icons.event_outlined,
                  ),
                  title: Text(workout.title),
                  subtitle: Text(
                    '${workout.day} · ${trainingStatus(context, workout.status)}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await openTrainingPage<void>(
                      context,
                      TrainingWorkoutPage(
                        _org,
                        _repo,
                        workout.id.toString(),
                        member: !_coach,
                      ),
                    );
                    if (mounted) setState(() => _revision++);
                  },
                ),
              ),
            ),
          ],
        ] else
          Panel(child: Text(l.chooseMember)),
      ],
    );
  }
}

class _ScheduleForm extends StatefulWidget {
  const _ScheduleForm(
    this.team,
    this.repository,
    this.member,
    this.memberName, {
    required this.program,
  });
  final Workspace team;
  final TeamTrainingRepository repository;
  final String member;
  final String? memberName;
  final bool program;

  @override
  State<_ScheduleForm> createState() => _ScheduleFormState();
}

class _ScheduleFormState extends State<_ScheduleForm> {
  api.WorkoutPublication? _selection;
  late DateTime _day = trainingToday(widget.team.timezone);
  String? _requestId;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final program = widget.program;
    final repo = widget.repository;
    final org = widget.team.id;
    final action = program ? l.assignWorkoutPlan : l.scheduleWorkout;
    return TrainingForm(
      title: action,
      action: action,
      fields: (busy) => [
        if (widget.memberName case final String name) Text(name),
        OutlinedButton(
          onPressed: busy
              ? null
              : () async {
                  final selected = await chooseTrainingItem(
                    context,
                    program ? l.choosePlan : l.chooseTemplate,
                    (offset) => program
                        ? repo.plans(org, offset)
                        : repo.templates(org, offset),
                    (row) => row.title,
                    subtitle: (row) => publicationVersion(context, row.version),
                  );
                  if (mounted && selected != null) {
                    setState(() {
                      _selection = selected;
                      _requestId = null;
                    });
                  }
                },
          child: Text(
            _selection?.title ?? (program ? l.choosePlan : l.chooseTemplate),
          ),
        ),
        ListTile(
          title: Text(program ? l.startDate : l.scheduledDate),
          subtitle: Text(
            '${MaterialLocalizations.of(context).formatMediumDate(_day)} · ${widget.team.timezone}',
          ),
          trailing: const Icon(Icons.event_outlined),
          onTap: busy
              ? null
              : () async {
                  final chosen = await chooseTrainingDate(
                    context,
                    widget.team.timezone,
                    initial: _day,
                  );
                  if (mounted && chosen != null) {
                    setState(() {
                      _day = chosen;
                      _requestId = null;
                    });
                  }
                },
        ),
      ],
      save: () async {
        final selected =
            _selection ??
            (throw const AccountFailure('invalidWorkoutPrescription'));
        final request = _requestId ??= const Uuid().v4();
        if (program) {
          await repo.assignPlan(
            org,
            widget.member,
            selected,
            trainingDate(_day),
            request,
          );
        } else {
          await repo.scheduleWorkout(
            org,
            widget.member,
            selected,
            trainingDate(_day),
            request,
          );
        }
        return true;
      },
    );
  }
}
