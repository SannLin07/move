import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as rpc;
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as idp;

import '../../features/account/domain/account.dart';

final serverClientProvider = Provider<rpc.Client>((ref) {
  const configured = String.fromEnvironment('MOVE_SERVER_URL');
  final local = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? 'http://10.0.2.2:8080/'
      : 'http://localhost:8080/';
  final String host = configured.trim().isEmpty ? local : configured.trim();
  final uri = Uri.tryParse(host);
  if (uri == null ||
      uri.host.isEmpty ||
      (uri.scheme != 'https' && !(kDebugMode && uri.scheme == 'http')) ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment) {
    throw const AccountFailure('connection');
  }
  final url = host.endsWith('/') ? host : '$host/';
  final client = rpc.Client(url, connectionTimeout: const Duration(seconds: 12))
    ..authSessionManager = FlutterAuthSessionManager();
  if (kIsWeb &&
      const bool.fromEnvironment(
        'MOVE_WEB_COOKIE_AUTH',
        defaultValue: kReleaseMode,
      )) {
    client.cookieAuth = true;
  }
  ref.onDispose(client.close);
  return client;
});

Future<T> serverRequest<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on AccountFailure {
    rethrow;
  } on rpc.MoveException catch (error) {
    throw AccountFailure(error.code);
  } on idp.EmailAccountLoginException catch (error) {
    throw AccountFailure(
      error.reason.name == 'tooManyAttempts'
          ? 'tooManyAttempts'
          : 'invalidCredentials',
    );
  } on idp.EmailAccountRequestException catch (error) {
    throw AccountFailure(switch (error.reason.name) {
      'policyViolation' => 'invalidPassword',
      'tooManyAttempts' => 'tooManyAttempts',
      _ => 'invalidCredentials',
    });
  } on idp.EmailAccountPasswordResetException catch (error) {
    throw AccountFailure(switch (error.reason.name) {
      'policyViolation' => 'invalidPassword',
      'tooManyAttempts' => 'tooManyAttempts',
      _ => 'invalidCredentials',
    });
  } on StateError catch (error) {
    debugPrint('MOVE request failed (${error.runtimeType}).');
    throw const AccountFailure('unavailable');
  } on ServerpodClientUnauthorized {
    throw const AccountFailure('unauthenticated');
  } on ServerpodClientForbidden {
    throw const AccountFailure('forbidden');
  } on TimeoutException {
    throw const AccountFailure('connection');
  } on ServerpodClientException catch (error) {
    debugPrint('MOVE request failed (${error.runtimeType}).');
    throw const AccountFailure('connection');
  } on Exception catch (error) {
    debugPrint('MOVE request failed (${error.runtimeType}).');
    throw const AccountFailure('unavailable');
  }
}

UuidValue uuid(String value) {
  try {
    return UuidValue.withValidation(value);
  } on FormatException {
    throw const AccountFailure('invalidLink');
  } on ArgumentError {
    throw const AccountFailure('invalidLink');
  }
}

Uint8List? bytesFrom(ByteData? data) =>
    data?.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

ByteData? bytesTo(Uint8List? data) =>
    data == null ? null : ByteData.sublistView(data);
