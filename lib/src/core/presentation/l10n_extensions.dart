import 'package:flutter/widgets.dart';
import 'package:momentum/l10n/app_localizations.dart';

/// The texts of the app in the language of this context.
extension L10nContext on BuildContext {
  /// The localized strings.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The language of the app: the first of the [preferred] ones that is
/// [supported], otherwise Portuguese.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  for (final wanted in preferred ?? const <Locale>[]) {
    for (final locale in supported) {
      if (locale.languageCode == wanted.languageCode) return locale;
    }
  }
  return const Locale('pt');
}
