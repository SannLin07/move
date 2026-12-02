import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../data/remote_account.dart';
import '../domain/account.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.accountSettings),
        leading: BackButton(onPressed: () => context.go('/workspaces')),
      ),
      body: PageBody(
        children: [
          asyncPanel(
            context,
            ref.watch(accountProvider),
            (account) => account == null
                ? FilledButton(
                    onPressed: () => context.go('/workspaces/sign-in'),
                    child: Text(context.l10n.signIn),
                  )
                : _ProfileForm(key: ValueKey(account.id), account: account),
            retry: () => ref.invalidate(accountProvider),
          ),
        ],
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({required this.account, super.key});
  final Account account;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.account.name);
  late final _timezone = TextEditingController(text: widget.account.timezone);
  late String _locale = widget.account.locale;
  bool _working = false;
  Object? _error;

  @override
  void dispose() {
    _name.dispose();
    _timezone.dispose();
    super.dispose();
  }

  Future<void> _change(Future<void> Function(AccountRepository) action) async {
    if (_working) return;
    setState(() {
      _working = true;
      _error = null;
    });
    try {
      await action(ref.read(accountRepositoryProvider));
    } on AccountFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    await _change((repo) async {
      await repo.update(_name.text, _locale, _timezone.text);
      if (!mounted) return;
      ref.read(localeProvider.notifier).select(_locale);
      ref.invalidate(accountProvider);
      showNotice(context, context.l10n.saved);
    });
  }

  Future<void> _image(bool remove) => _change((repo) async {
    final image = remove ? null : await selectImage();
    if (!remove && image == null) return;
    await repo.setImage(image);
    if (!mounted) return;
    ref.invalidate(accountProvider);
    showNotice(context, context.l10n.saved);
  });

  Future<void> _signOut() => _change((repo) async {
    final revoked = await repo.signOut();
    if (!mounted) return;
    ref.invalidate(accountProvider);
    if (!revoked) showNotice(context, context.l10n.connectionError);
    context.go('/workspaces');
  });

  Future<void> _delete() async {
    final password = await showDialog<String>(
      context: context,
      builder: (dialog) => const _DeleteDialog(),
    );
    if (!mounted || password == null) return;
    await _change((repo) async {
      await repo.delete(password);
      if (!mounted) return;
      ref.invalidate(accountProvider);
      context.go('/workspaces');
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final account = widget.account;
    if (account.offline) {
      return Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(account.name),
            Text(l.syncPaused),
            if (_error case final Object error)
              InlineError(failureText(context, error)),
            OutlinedButton(
              onPressed: _working ? null : _signOut,
              child: Text(l.signOut),
            ),
          ],
        ),
      );
    }
    return Form(
      key: _form,
      child: Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundImage: account.image == null
                      ? null
                      : MemoryImage(account.image!),
                  child: account.image == null
                      ? const Icon(Icons.person_outline)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(account.email)),
              ],
            ),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: _working ? null : () => _image(false),
                  child: Text(l.changePhoto),
                ),
                if (account.image != null)
                  TextButton(
                    onPressed: _working ? null : () => _image(true),
                    child: Text(l.removePhoto),
                  ),
              ],
            ),
            TextFormField(
              controller: _name,
              enabled: !_working,
              maxLength: 80,
              decoration: InputDecoration(labelText: l.displayName),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? l.requiredField : null,
            ),
            TextFormField(
              controller: _timezone,
              enabled: !_working,
              decoration: InputDecoration(
                labelText: l.planningTimezone,
                hintText: 'Asia/Yangon',
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? l.requiredField : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _locale,
              isExpanded: true,
              decoration: InputDecoration(labelText: l.displayLanguage),
              items: [
                DropdownMenuItem(value: 'en', child: Text(l.english)),
                DropdownMenuItem(value: 'my', child: Text(l.burmese)),
              ],
              onChanged: _working
                  ? null
                  : (value) {
                      if (value != null) setState(() => _locale = value);
                    },
            ),
            if (_error case final Object error)
              InlineError(failureText(context, error)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _working ? null : _save,
              child: Text(_working ? l.loading : l.save),
            ),
            OutlinedButton(
              onPressed: _working ? null : _signOut,
              child: Text(l.signOut),
            ),
            TextButton(
              onPressed: _working ? null : _delete,
              child: Text(l.deleteAccount),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeleteDialog extends StatefulWidget {
  const _DeleteDialog();

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _password = TextEditingController();
  bool _valid = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.deleteAccount),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.deleteAccountBody),
            const SizedBox(height: 12),
            TextField(
              controller: _password,
              obscureText: true,
              decoration: InputDecoration(labelText: l.password),
              onChanged: (value) => setState(() => _valid = value.isNotEmpty),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: _valid
              ? () => Navigator.pop(context, _password.text)
              : null,
          child: Text(l.deleteAccount),
        ),
      ],
    );
  }
}
