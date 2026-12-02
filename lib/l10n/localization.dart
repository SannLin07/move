import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'generated/app_localizations.dart';

extension MoveLocalization on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

final localeProvider = NotifierProvider<DisplayLocale, Locale?>(
  DisplayLocale.new,
);

final class DisplayLocale extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  void select(String language) => state = Locale(language);
}
