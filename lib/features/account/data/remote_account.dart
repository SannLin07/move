import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as rpc;
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/bootstrap/server_client.dart';
import '../../personal_sync/domain/sync_feature.dart';
import '../domain/account.dart';

final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => RemoteAccount(ref.watch(serverClientProvider)),
);

final accountProvider = AsyncNotifierProvider<AccountController, Account?>(
  AccountController.new,
);

final class AccountController extends AsyncNotifier<Account?> {
  @override
  Future<Account?> build() {
    final repository = ref.watch(accountRepositoryProvider);
    final subscription = repository.changes.listen((_) => ref.invalidateSelf());
    ref.onDispose(subscription.cancel);
    return repository.restore();
  }
}

final class RemoteAccount implements AccountRepository {
  RemoteAccount(this._client);
  final rpc.Client _client;
  Future<bool>? _initialized;
  bool _restoring = false;
  static const _offlineProfileKey = 'move.personal.session-profile.v1';
  SharedPreferencesAsync get _preferences => SharedPreferencesAsync();

  @override
  Stream<void> get changes {
    final notifier = _client.auth.authInfoListenable;
    late StreamController<void> stream;
    void changed() {
      if (!_restoring) stream.add(null);
    }

    stream = StreamController<void>(
      onListen: () => notifier.addListener(changed),
      onCancel: () => notifier.removeListener(changed),
    );
    return stream.stream;
  }

  @override
  Future<Account?> restore() => serverRequest(() async {
    _restoring = true;
    try {
      await (_initialized ??= _client.auth.initialize());
    } on Exception {
      _initialized = null;
      rethrow;
    } finally {
      _restoring = false;
    }
    final identity = _client.auth.authInfoListenable.value;
    if (identity == null) return null;
    try {
      final profile = await serverRequest(
        () async => _profile(await _client.account.getMe()),
      );
      if (_client.auth.authInfoListenable.value?.authUserId !=
          identity.authUserId) {
        return null;
      }
      if (personalSyncEnabled) {
        await _cacheProfile(identity.authUserId.toString(), profile);
      }
      return profile;
    } on AccountFailure catch (error) {
      if (error.code == 'unauthenticated' || error.code == 'forbidden') {
        if (_client.auth.authInfoListenable.value?.authUserId ==
            identity.authUserId) {
          await _client.auth.updateSignedInUser(null);
        }
        return null;
      }
      final expiresAt = identity.tokenExpiresAt;
      if (error.code == 'connection' &&
          personalSyncEnabled &&
          expiresAt != null &&
          expiresAt.isAfter(DateTime.now()) &&
          _client.auth.authInfoListenable.value?.authUserId ==
              identity.authUserId) {
        final cached = await _cachedProfile(identity.authUserId.toString());
        if (_client.auth.authInfoListenable.value?.authUserId !=
            identity.authUserId) {
          return null;
        }
        if (cached != null) return cached;
      }
      rethrow;
    }
  });

  Future<void> _cacheProfile(String authId, Account profile) async {
    try {
      await _preferences.setString(
        _offlineProfileKey,
        jsonEncode({
          'principal': authId,
          'profile': profile.id,
          'name': profile.name,
          'locale': profile.locale,
          'timezone': profile.timezone,
        }),
      );
    } on Exception catch (error) {
      debugPrint('MOVE could not cache the profile (${error.runtimeType}).');
    }
  }

  Future<Account?> _cachedProfile(String authId) async {
    try {
      final raw = await _preferences.getString(_offlineProfileKey);
      if (raw == null) return null;
      final values = jsonDecode(raw) as Map<String, Object?>;
      if (values['principal'] != authId) return null;
      return Account(
        id: values['profile'] as String,
        email: '',
        name: values['name'] as String,
        locale: values['locale'] as String,
        timezone: values['timezone'] as String,
        isAdmin: false,
        offline: true,
      );
    } on Exception catch (error) {
      debugPrint(
        'MOVE could not read the cached profile (${error.runtimeType}).',
      );
      return null;
    } on TypeError {
      return null;
    }
  }

  @override
  Future<void> signIn(String email, String password) => serverRequest(() async {
    final auth = await _client.emailIdp.login(email: email, password: password);
    await _client.auth.updateSignedInUser(auth);
  });

  @override
  Future<String> requestCode(String email, {required bool reset}) =>
      serverRequest(
        () async =>
            (reset
                    ? await _client.emailIdp.startPasswordReset(email: email)
                    : await _client.emailIdp.startRegistration(email: email))
                .toString(),
      );

  @override
  Future<String> verifyCode(
    String request,
    String code, {
    required bool reset,
  }) => serverRequest(
    () => reset
        ? _client.emailIdp.verifyPasswordResetCode(
            passwordResetRequestId: uuid(request),
            verificationCode: code,
          )
        : _client.emailIdp.verifyRegistrationCode(
            accountRequestId: uuid(request),
            verificationCode: code,
          ),
  );

  @override
  Future<void> finish(String token, String password, {required bool reset}) =>
      serverRequest(() async {
        if (reset) {
          await _client.emailIdp.finishPasswordReset(
            finishPasswordResetToken: token,
            newPassword: password,
          );
        } else {
          final auth = await _client.emailIdp.finishRegistration(
            registrationToken: token,
            password: password,
          );
          await _client.auth.updateSignedInUser(auth);
        }
      });

  @override
  Future<bool> signOut() => serverRequest(_client.auth.signOutDevice);

  @override
  Future<Account> update(String name, String locale, String timezone) =>
      serverRequest(
        () async => _profile(
          await _client.account.updateProfile(name, locale, timezone),
        ),
      );

  @override
  Future<Account> setImage(Uint8List? image) => serverRequest(
    () async => _profile(await _client.account.setProfileImage(bytesTo(image))),
  );

  @override
  Future<void> delete(String password) => serverRequest(() async {
    await _client.account.deleteAccount(password);
    await _client.auth.signOutDevice();
  });
}

Account _profile(rpc.AccountView model) => Account(
  id: model.id.toString(),
  email: model.email,
  name: model.displayName,
  locale: model.locale,
  timezone: model.planningTimezone,
  isAdmin: model.platformAdministrator,
  image: bytesFrom(model.image),
);
