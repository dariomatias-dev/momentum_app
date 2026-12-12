import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';

import 'helpers/pump_app.dart';
import 'helpers/pump_golden.dart';

const _cancelLabels = {
  'en': 'Cancel',
  'es': 'Cancelar',
  'pt': 'Cancelar',
  'zh': '取消',
};

void main() {
  group('MomentumApp', () {
    testWidgets('builds inside a ProviderScope', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('uses Momentum as the app title', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));

      final title = tester.widget<Title>(find.byType(Title));
      expect(title.title, 'Momentum');

      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.debugShowCheckedModeBanner, isFalse);
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('translates the Material widgets in $locale', (tester) async {
        tester.platformDispatcher.localesTestValue = [locale];
        addTearDown(tester.platformDispatcher.clearLocalesTestValue);

        await tester.pumpWidget(const ProviderScope(child: MomentumApp()));
        final context = tester.element(find.byType(Scaffold));

        expect(tester.takeException(), isNull);
        expect(
          MaterialLocalizations.of(context).cancelButtonLabel,
          _cancelLabels[locale.languageCode],
        );
      });
    }
  });

  group('test helpers', () {
    testWidgets('pumpApp wraps the child in a ProviderScope', (tester) async {
      await pumpApp(tester, const Text('child'));

      expect(find.text('child'), findsOneWidget);
      expect(find.byType(ProviderScope), findsOneWidget);
    });

    testWidgets('pumpGolden renders at the phone size', (tester) async {
      await pumpGolden(tester, const Scaffold(), theme: ThemeData());

      expect(tester.view.physicalSize, goldenPhoneSize);
      expect(tester.view.devicePixelRatio, 1);
    });
  });
}
