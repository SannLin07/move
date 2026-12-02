import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../features/account/domain/account.dart';
import '../../l10n/localization.dart';
import '../../ui/design.dart';

String failureText(BuildContext context, Object error) {
  final l = context.l10n;
  return switch (error) {
    AccountFailure(
      code: 'forbidden' ||
          'unauthenticated' ||
          'selfChangeForbidden' ||
          'membershipRemoved' ||
          'invalidAssignment',
    ) =>
      l.notAllowed,
    AccountFailure(code: 'invalidCredentials' || 'verifiedEmailRequired') =>
      l.invalidCredentials,
    AccountFailure(code: 'tooManyAttempts') => l.tooManyAttempts,
    AccountFailure(code: 'invalidEmail') => l.emailInvalid,
    AccountFailure(code: 'invalidPassword') => l.passwordInvalid,
    AccountFailure(code: 'invalidTimezone') => l.timezoneInvalid,
    AccountFailure(code: 'invalidImage') => l.imageInvalid,
    AccountFailure(code: 'invalidLink') => l.invalidLink,
    AccountFailure(code: 'lastOwner') => l.lastOwnerError,
    AccountFailure(code: 'duplicateInvitation') => l.invitationDuplicate,
    AccountFailure(code: 'invitationExpired' || 'invitationUnavailable') =>
      l.invitationUnavailable,
    AccountFailure(code: 'alreadyMember') => l.alreadyMember,
    AccountFailure(code: 'connection') => l.connectionError,
    AccountFailure(code: 'workoutVersionConflict') => l.trainingVersionConflict,
    AccountFailure(code: 'invalidMediaUrl') => l.exerciseMedia,
    AccountFailure(code: 'workoutArchived' || 'workoutExerciseUnavailable') =>
      l.trainingArchivedError,
    AccountFailure(code: 'invalidWorkoutPrescription') =>
      l.trainingPrescriptionInvalid,
    AccountFailure(code: 'invalidPlanSlots') => l.trainingSlotsInvalid,
    AccountFailure(code: 'invalidWorkoutDate') => l.trainingDateInvalid,
    AccountFailure(code: 'workoutScheduleLocked') => l.trainingScheduleLocked,
    AccountFailure(code: 'categoryExists') => l.trainingCategoryExists,
    AccountFailure(code: 'categoryHasExercises') => l.trainingCategoryInUse,
    AccountFailure(code: 'teamActiveWorkout') => l.trainingAnotherActive,
    AccountFailure(code: 'invalidWorkoutTransition') =>
      l.trainingSessionRejected,
    _ => l.requestFailed,
  };
}

Widget asyncPanel<T>(
  BuildContext context,
  AsyncValue<T> value,
  Widget Function(T) data, {
  required VoidCallback retry,
}) => value.when(
  skipLoadingOnRefresh: false,
  data: data,
  error: (error, _) => RetryPanel(error: error, retry: retry),
  loading: () => LoadingPanel(),
);

class LoadingPanel extends StatelessWidget {
  const LoadingPanel({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Center(
      child: CircularProgressIndicator(semanticsLabel: context.l10n.loading),
    ),
  );
}

class RetryPanel extends StatelessWidget {
  const RetryPanel({required this.error, required this.retry, super.key});
  final Object error;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InlineError(failureText(context, error)),
        OutlinedButton(onPressed: retry, child: Text(context.l10n.retry)),
      ],
    ),
  );
}

Future<bool> confirmAction(
  BuildContext context,
  String title, [
  String? description,
]) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: description == null ? null : Text(description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(dialog.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(dialog.l10n.confirm),
          ),
        ],
      ),
    ) ??
    false;

Future<Uint8List?> selectImage() async {
  try {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 82,
    );
    if (file == null) return null;
    if (await file.length() > 384 * 1024) {
      throw const AccountFailure('invalidImage');
    }
    return await file.readAsBytes();
  } on PlatformException catch (error) {
    debugPrint('MOVE image picker failed (${error.code}).');
    throw const AccountFailure('invalidImage');
  }
}

class PagedRows<T> extends StatefulWidget {
  const PagedRows({
    required this.load,
    required this.row,
    required this.empty,
    this.revision = 0,
    super.key,
  });
  final Future<List<T>> Function(int offset) load;
  final Widget Function(T value) row;
  final String empty;
  final int revision;

  @override
  State<PagedRows<T>> createState() => _PagedRowsState<T>();
}

class _PagedRowsState<T> extends State<PagedRows<T>> {
  static const _size = 50;
  final _rows = <T>[];
  bool _more = true;
  bool _loading = true;
  Object? _error;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant PagedRows<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.revision != oldWidget.revision) {
      _generation++;
      _rows.clear();
      _more = true;
      _load();
    }
  }

  Future<void> _load() async {
    final generation = _generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await widget.load(_rows.length);
      if (!mounted || generation != _generation) return;
      setState(() {
        _rows.addAll(result);
        _more = result.length >= _size;
      });
    } on AccountFailure catch (error) {
      if (mounted && generation == _generation) setState(() => _error = error);
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final row in _rows) widget.row(row),
      if (_loading) const LoadingPanel(),
      if (_error case final Object error)
        RetryPanel(error: error, retry: _load),
      if (!_loading && _error == null)
        if (_rows.isEmpty)
          Panel(child: Text(widget.empty))
        else if (_more)
          OutlinedButton(onPressed: _load, child: Text(context.l10n.loadMore)),
    ],
  );
}
