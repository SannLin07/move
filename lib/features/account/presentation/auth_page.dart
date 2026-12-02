import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../data/remote_account.dart';
import '../domain/account.dart';

enum _AuthMode { login, register, reset }

class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();
  final _form = GlobalKey<FormState>();
  _AuthMode _mode = _AuthMode.login;
  String? _request;
  String? _verifiedToken;
  bool _busy = false;
  Object? _error;

  void _switch(_AuthMode mode) {
    setState(() {
      _mode = mode;
      _request = null;
      _verifiedToken = null;
      _password.clear();
      _code.clear();
      _error = null;
    });
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    final l = context.l10n;
    final repo = ref.read(accountRepositoryProvider);
    final mode = _mode;
    final request = _request;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (mode == _AuthMode.login) {
        await repo.signIn(_email.text.trim(), _password.text);
        if (!mounted) return;
        ref.invalidate(accountProvider);
        context.go('/workspaces');
      } else if (request == null) {
        final value = await repo.requestCode(
          _email.text.trim(),
          reset: mode == _AuthMode.reset,
        );
        if (mounted) setState(() => _request = value);
      } else {
        final token =
            _verifiedToken ??
            await repo.verifyCode(
              request,
              _code.text.trim(),
              reset: mode == _AuthMode.reset,
            );
        if (!mounted) return;
        _verifiedToken = token;
        await repo.finish(
          token,
          _password.text,
          reset: mode == _AuthMode.reset,
        );
        if (!mounted) return;
        if (mode == _AuthMode.reset) {
          _switch(_AuthMode.login);
          showNotice(context, l.passwordResetDone);
        } else {
          ref.invalidate(accountProvider);
          context.go('/workspaces');
        }
      }
    } on AccountFailure catch (error) {
      if (mounted) {
        setState(() {
          if (error.code != 'invalidPassword') {
            _verifiedToken = null;
          }
          _error = error;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final verifying = _request != null;
    final labels = {
      _AuthMode.login: l.signIn,
      _AuthMode.register: l.register,
      _AuthMode.reset: l.resetPassword,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(labels[_mode]!),
        leading: BackButton(onPressed: () => context.go('/workspaces')),
      ),
      body: PageBody(
        children: [
          Form(
            key: _form,
            child: Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final entry in labels.entries)
                        ChoiceChip(
                          label: Text(entry.value),
                          selected: _mode == entry.key,
                          onSelected: _busy ? null : (_) => _switch(entry.key),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _email,
                    enabled: !_busy && !verifying,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: InputDecoration(labelText: l.email),
                    validator: (value) =>
                        value == null ||
                            !RegExp(r'^\S+@\S+\.\S+$').hasMatch(value.trim())
                        ? l.emailInvalid
                        : null,
                  ),
                  if (verifying) ...[
                    const SizedBox(height: 12),
                    Text(l.checkEmail),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _code,
                      enabled: !_busy && _verifiedToken == null,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      decoration: InputDecoration(
                        labelText: l.verificationCode,
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? l.requiredField
                          : null,
                    ),
                  ],
                  if (_mode == _AuthMode.login || verifying) ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _password,
                      enabled: !_busy,
                      obscureText: true,
                      autofillHints: [
                        verifying
                            ? AutofillHints.newPassword
                            : AutofillHints.password,
                      ],
                      decoration: InputDecoration(
                        labelText: verifying ? l.newPassword : l.password,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return l.requiredField;
                        }
                        return verifying && value.length < 8
                            ? l.passwordInvalid
                            : null;
                      },
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ],
                  if (_error case final Object error)
                    InlineError(failureText(context, error)),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _busy ? null : _submit,
                    child: Text(
                      _busy
                          ? l.loading
                          : _mode == _AuthMode.login
                          ? l.signIn
                          : verifying
                          ? l.verifyCode
                          : l.sendCode,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
