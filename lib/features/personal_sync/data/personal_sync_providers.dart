import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as rpc;

import '../../../app/bootstrap/server_client.dart';
import '../../../workouts/workout_store.dart';
import '../../account/data/remote_account.dart';
import '../../account/domain/account.dart';
import '../domain/sync_feature.dart';
import '../domain/sync_transport.dart';
import 'sync_runner.dart';

final sqliteWorkoutStoreProvider = Provider<SqliteWorkoutStore?>((ref) => null);

final personalStoreProvider = FutureProvider<PersonalWorkoutStore?>((
  ref,
) async {
  if (!personalSyncEnabled) return null;
  final guest = ref.watch(sqliteWorkoutStoreProvider);
  final account = ref.watch(accountProvider).asData?.value;
  if (guest == null || account == null) return null;
  final scope = await guest.personalScope(account.id);
  return scope == null ? null : PersonalWorkoutStore(guest, scope);
});

final personalRunnerProvider = Provider<PersonalSyncRunner?>((ref) {
  final local = ref.watch(personalStoreProvider).asData?.value;
  if (local == null) return null;
  final runner = PersonalSyncRunner(
    local,
    _ServerSync(ref.watch(serverClientProvider)),
    onSessionRejected: () => ref.invalidate(accountProvider),
  );
  ref.onDispose(runner.dispose);
  runner.start();
  return runner;
});

final class _ServerSync implements PersonalSyncTransport {
  _ServerSync(this._client);
  final rpc.Client _client;

  @override
  Future<SyncAcknowledgement> push(
    PersonalScope scope,
    PersonalCommand command,
  ) => serverRequest(() async {
    final results = await _client.workoutSync.pushCommands(
      uuid(scope.profileId),
      uuid(scope.organizationId),
      [
        rpc.WorkoutSyncCommand(
          operationId: uuid(command.operationId),
          workoutId: uuid(command.workoutId),
          baseRevision: command.baseRevision,
          kind: command.kind,
          payload: command.payload,
        ),
      ],
    );
    final result = results.single;
    if (result.operationId.toString() != command.operationId) {
      throw const AccountFailure('unavailable');
    }
    return (code: result.code, revision: result.revision);
  });

  @override
  Future<SyncPage> pull(PersonalScope scope, String? cursor) =>
      serverRequest(() async {
        final page = await _client.workoutSync.pullChanges(
          uuid(scope.profileId),
          uuid(scope.organizationId),
          cursor == null ? null : uuid(cursor),
        );
        return (
          cursor: page.cursor?.toString(),
          hasMore: page.hasMore,
          changes: [
            for (final change in page.changes)
              (
                workoutId: change.workoutId.toString(),
                revision: change.revision,
                payload: change.payload,
              ),
          ],
        );
      });
}
