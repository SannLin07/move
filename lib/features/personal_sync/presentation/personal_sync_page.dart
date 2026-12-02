import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_workout_core/workout_snapshot.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../../workouts/workout.dart';
import '../../../workouts/workout_store.dart';
import '../../account/data/remote_account.dart';
import '../../account/domain/account.dart';
import '../../workspaces/data/remote_workspaces.dart';
import '../../workspaces/presentation/workspace_pages.dart';
import '../data/personal_sync_providers.dart';
import '../data/sync_runner.dart';
import '../domain/sync_feature.dart';

class PersonalSyncPage extends ConsumerStatefulWidget {
  const PersonalSyncPage({super.key});

  @override
  ConsumerState<PersonalSyncPage> createState() => _PersonalSyncPageState();
}

class _PersonalSyncPageState extends ConsumerState<PersonalSyncPage> {
  Object? _error;
  bool _busy = false;

  Future<void> _enable(Account account, SqliteWorkoutStore store) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final workspaces = await ref.read(workspaceRepositoryProvider).list();
      if (!mounted || ref.read(accountProvider).asData?.value?.id != account.id) {
        return;
      }
      final workspace = workspaces
          .where((item) => item.personal && item.active)
          .singleOrNull;
      if (workspace == null) throw const AccountFailure('forbidden');
      await store.enablePersonal((
        profileId: account.id,
        organizationId: workspace.id,
      ));
      if (mounted) ref.invalidate(personalStoreProvider);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final store = ref.watch(sqliteWorkoutStoreProvider);
    if (!personalSyncEnabled || store == null) {
      return WorkspaceScaffold(
        title: l.personalSync,
        children: [Text(l.personalDetail)],
      );
    }
    return AccountGuard(l.personalSync, (account) {
      final value = ref.watch(personalStoreProvider);
      final runner = ref.watch(personalRunnerProvider);
      if (runner != null) {
        return _SyncDetails(
          key: ValueKey(account.id),
          runner: runner,
          device: store,
        );
      }
      return WorkspaceScaffold(
        title: l.personalSync,
        children: [
          Text(l.personalSyncDescription),
          if (_error case final Object error)
            InlineError(failureText(context, error)),
          asyncPanel(
            context,
            value,
            (_) => FilledButton(
              onPressed: _busy || account.offline
                  ? null
                  : () => _enable(account, store),
              child: Text(l.enablePersonalSync),
            ),
            retry: () => ref.invalidate(personalStoreProvider),
          ),
          if (_busy) const LoadingPanel(),
        ],
      );
    });
  }
}

typedef _SyncData = ({
  SyncSummary summary,
  int guest,
  int quarantine,
  int recovery,
});

class _SyncDetails extends StatefulWidget {
  const _SyncDetails({required this.runner, required this.device, super.key});

  final PersonalSyncRunner runner;
  final SqliteWorkoutStore device;

  @override
  State<_SyncDetails> createState() => _SyncDetailsState();
}

class _SyncDetailsState extends State<_SyncDetails> {
  late Future<_SyncData> _data = _read();
  bool _busy = false;
  Object? _error;

  PersonalWorkoutStore get _store => widget.runner.store;

  Future<_SyncData> _read() async => (
    summary: await _store.summary(),
    guest: await _store.guestCount(),
    quarantine: await widget.device.quarantinedCount(),
    recovery: (await _store.recoveryCopies()).length,
  );

  void _refresh() {
    if (mounted) setState(() => _data = _read());
  }

  @override
  void initState() {
    super.initState();
    widget.runner.addListener(_refresh);
  }

  @override
  void didUpdateWidget(covariant _SyncDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.runner != widget.runner) {
      oldWidget.runner.removeListener(_refresh);
      widget.runner.addListener(_refresh);
      _data = _read();
    }
  }

  @override
  void dispose() {
    widget.runner.removeListener(_refresh);
    super.dispose();
  }

  Future<void> _action(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        _refresh();
      }
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final workouts = (await _store.load())
        .where((workout) => workout.status != WorkoutStatus.inProgress)
        .toList();
    if (!mounted) return;
    final selected = await showDialog<Workout>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text(l.chooseWorkout),
        children: [
          for (final row in workouts)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialog, row),
              child: Text('${row.title} · ${row.day}'),
            ),
          if (workouts.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l.membersEmpty),
            ),
        ],
      ),
    );
    if (!mounted || selected == null) return;
    if (!await confirmAction(
          context,
          l.deleteAccountWorkout,
          l.deleteAccountWorkoutBody,
        ) ||
        !mounted) {
      return;
    }
    await _store.deleteWorkout(selected);
    unawaited(widget.runner.run());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final runner = widget.runner;
    return WorkspaceScaffold(
      title: l.personalSync,
      children: [
        Text(l.personalSyncDescription),
        WorkspaceLink(
          l.openAccountWorkouts,
          Icons.fitness_center_outlined,
          '/workspaces/personal/workouts',
        ),
        if (_error case final Object error)
          InlineError(failureText(context, error)),
        if (runner.failure != null) Text(l.syncPaused),
        if (runner.syncing || _busy) const LoadingPanel(),
        OutlinedButton(
          onPressed: _busy || runner.syncing
              ? null
              : () => runner.run(retry: true),
          child: Text(l.syncNow),
        ),
        FutureBuilder<_SyncData>(
          future: _data,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return RetryPanel(error: snapshot.error!, retry: _refresh);
            }
            final data = snapshot.data;
            if (data == null) return const LoadingPanel();
            final summary = data.summary;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Panel(
                  child: Text(
                    summary.issues.isNotEmpty
                        ? l.syncNeedsAttention
                        : summary.pending == 0 && summary.lastSuccess != null
                        ? l.syncUpToDate
                        : l.savedLocally,
                  ),
                ),
                const SizedBox(height: 8),
                if (data.quarantine > 0) Text(l.deviceRecordsNeedReview),
                if (data.guest == 0) Text(l.noWorkoutsToCopy),
                OutlinedButton(
                  onPressed: _busy || data.guest == 0
                      ? null
                      : () => _action(() async {
                          if (!await confirmAction(
                                context,
                                '${l.copyDeviceWorkouts} (${data.guest})',
                                l.copyDeviceWorkoutsBody,
                              ) ||
                              !mounted) {
                            return;
                          }
                          await _store.copyGuestWorkouts();
                          if (mounted) {
                            showNotice(this.context, l.savedLocally);
                            unawaited(runner.run());
                          }
                        }),
                  child: Text('${l.copyDeviceWorkouts} (${data.guest})'),
                ),
                for (final issue in summary.issues)
                  _IssueCard(
                    issue: issue,
                    useCloud: _busy
                        ? null
                        : () => _action(() async {
                            if (!await confirmAction(
                                  context,
                                  l.keepCloudVersion,
                                  l.keepCloudVersionBody,
                                ) ||
                                !mounted) {
                              return;
                            }
                            await _store.useCloudAndArchive(issue.workoutId);
                            if (mounted) showNotice(this.context, l.saved);
                          }),
                  ),
                if (data.recovery > 0)
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _action(() async {
                            final copies = await _store.recoveryCopies();
                            await Clipboard.setData(
                              ClipboardData(
                                text: jsonEncode(
                                  copies.map(jsonDecode).toList(),
                                ),
                              ),
                            );
                            if (mounted) showNotice(this.context, l.copied);
                          }),
                    child: Text('${l.copyRecovery} (${data.recovery})'),
                  ),
                TextButton(
                  onPressed: _busy ? null : () => _action(_delete),
                  child: Text(l.deleteAccountWorkout),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.issue, this.useCloud});

  final SyncIssue issue;
  final VoidCallback? useCloud;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    String describe(String? payload) {
      if (payload == null) return l.cloudWorkoutMissing;
      final workout = decodeWorkout(payload);
      return '${workout.title} · ${workout.day} · ${workout.setsDone}/${workout.totalSets}';
    }

    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${l.deviceWorkout} · ${describe(issue.local)}'),
          Text('${l.cloudWorkout} · ${describe(issue.cloud)}'),
          TextButton(onPressed: useCloud, child: Text(l.keepCloudVersion)),
        ],
      ),
    );
  }
}
