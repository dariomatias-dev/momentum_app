import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/home_shell.dart';

void main() {
  const cases = {
    [Locale('pt', 'BR')]: 'pt',
    [Locale('en', 'US')]: 'en',
    [Locale('es', 'MX')]: 'es',
    [Locale('zh', 'CN')]: 'zh',
    [Locale('fr', 'FR')]: 'pt',
    [Locale('fr', 'FR'), Locale('es', 'ES')]: 'es',
  };

  for (final MapEntry(key: preferred, value: language) in cases.entries) {
    testWidgets('speaks $language for $preferred', (tester) async {
      tester.platformDispatcher.localesTestValue = preferred;
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));
      final context = tester.element(find.byType(HomeShell));

      expect(context.l10n.localeName, language);
    });
  }

  test('falls back to Portuguese without preferred languages', () {
    expect(
      resolveAppLocale(null, AppLocalizations.supportedLocales),
      const Locale('pt'),
    );
  });
}
