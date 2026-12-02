import 'dart:typed_data';

final class Account {
  const Account({
    required this.id,
    required this.email,
    required this.name,
    required this.locale,
    required this.timezone,
    required this.isAdmin,
    this.image,
    this.offline = false,
  });
  final String id;
  final String email;
  final String name;
  final String locale;
  final String timezone;
  final bool isAdmin, offline;
  final Uint8List? image;
}

final class AccountFailure implements Exception {
  const AccountFailure(this.code);
  final String code;
}

abstract interface class AccountRepository {
  Stream<void> get changes;
  Future<Account?> restore();
  Future<void> signIn(String email, String password);
  Future<String> requestCode(String email, {required bool reset});
  Future<String> verifyCode(String request, String code, {required bool reset});
  Future<void> finish(String token, String password, {required bool reset});
  Future<bool> signOut();
  Future<Account> update(String name, String locale, String timezone);
  Future<Account> setImage(Uint8List? image);
  Future<void> delete(String password);
}
