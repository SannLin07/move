import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../workouts/workout_store.dart';
import '../../account/domain/account.dart';
import '../domain/sync_transport.dart';

final class PersonalSyncRunner extends ChangeNotifier {
  PersonalSyncRunner(this.store, this._transport, {this.onSessionRejected});

  final PersonalWorkoutStore store;
  final PersonalSyncTransport _transport;
  final VoidCallback? onSessionRejected;
  bool _disposed = false;
  Timer? _timer;
  bool syncing = false;
  String? failure;
  int updates = 0;

  void start() {
    _timer ??= Timer.periodic(
      const Duration(seconds: 30),
      (_) => unawaited(run()),
    );
    unawaited(run());
  }

  Future<void> run({bool retry = false}) async {
    if (syncing || _disposed) return;
    syncing = true;
    _notify();
    var applied = false;
    try {
      if (!retry && (await store.retryAfter())?.isAfter(DateTime.now()) == true) {
        return;
      }
      if (_disposed) return;
      for (var count = 0; count < 40 && !_disposed; count++) {
        final command = await store.nextCommand();
        if (_disposed || command == null) break;
        final result = await _transport.push(store.scope, command);
        if (_disposed) return;
        await store.acknowledge(command, result.code, result.revision);
        applied = true;
      }
      var cursor = await store.cursor();
      for (var page = 0; page < 12 && !_disposed; page++) {
        SyncPage result;
        try {
          result = await _transport.pull(store.scope, cursor);
        } on AccountFailure catch (e) {
          if (e.code != 'syncResetRequired' || cursor == null) rethrow;
          await store.resetCursor();
          cursor = null;
          continue;
        }
        if (_disposed) return;
        await store.applyChanges(result.changes, result.cursor);
        applied |= result.changes.isNotEmpty;
        if (!result.hasMore) break;
        cursor = result.cursor;
      }
      if (!_disposed) {
        await store.attempted(success: true);
        failure = null;
      }
    } on AccountFailure catch (e) {
      failure = e.code;
      await _recordFailure();
      if (!_disposed && e.code == 'unauthenticated') onSessionRejected?.call();
    } on Exception catch (e) {
      debugPrint('MOVE workout synchronization failed (${e.runtimeType}).');
      failure = 'unavailable';
      await _recordFailure();
    } finally {
      if (applied) updates++;
      syncing = false;
      _notify();
    }
  }

  Future<void> _recordFailure() async {
    if (_disposed) return;
    try {
      await store.attempted(success: false);
    } on Exception catch (error) {
      debugPrint('MOVE could not save retry state (${error.runtimeType}).');
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
