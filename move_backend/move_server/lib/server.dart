import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' as auth;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

typedef VerificationDelivery = Future<void> Function(
  String purpose,
  UuidValue requestId,
  String email,
  String code,
);

void configureAuth(Serverpod pod, {VerificationDelivery? delivery}) {
  final isLocal =
      pod.runMode == ServerpodRunMode.development ||
      pod.runMode == ServerpodRunMode.test;
  final send = delivery ?? _deliverLocalCode;
  final email = !isLocal && delivery == null
      ? ServerpodCloudEmailIdpConfig(appDisplayName: 'MOVE.')
      : EmailIdpConfigFromPasswords(
          sendRegistrationVerificationCode: (
            session, {
            required email,
            required accountRequestId,
            required verificationCode,
            required transaction,
          }) => send('registration', accountRequestId, email, verificationCode),
          sendPasswordResetVerificationCode:
              (
                session, {
                required email,
                required passwordResetRequestId,
                required verificationCode,
                required transaction,
              }) => send(
                'password-reset',
                passwordResetRequestId,
                email,
                verificationCode,
              ),
        );

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      auth.ServerSideSessionsConfigFromPasswords(
        defaultSessionLifetime: const Duration(days: 30),
      ),
    ],
    identityProviderBuilders: [email],
  );
}

Future<void> _deliverLocalCode(
  String purpose,
  UuidValue requestId,
  String email,
  String code,
) async {
  final path = Platform.environment['MOVE_AUTH_CODE_DIR'];
  if (path == null || path.isEmpty) {
    throw StateError('Local verification delivery is unavailable.');
  }
  final directory = Directory(path);
  final stat = await directory.stat();
  if (stat.type != FileSystemEntityType.directory || stat.mode & 0x3f != 0) {
    throw StateError('Local verification delivery needs a private directory.');
  }
  final file = File.fromUri(directory.uri.resolve('$purpose-$requestId.txt'));
  await file.writeAsString('$email\n$code\n', flush: true);
}

Future<void> run(List<String> args) async {
  final pod = Serverpod(args, Protocol(), Endpoints());
  configureAuth(pod);
  await pod.start();
}
