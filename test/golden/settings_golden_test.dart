@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';

import '../helpers/app_data_overrides.dart';
import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';
import '../helpers/use_window.dart';

Future<void> settle(WidgetTester tester) async {
  for (var frame = 0; frame < 30; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  Future<void> pump(
    WidgetTester tester, {
    Brightness brightness = Brightness.light,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      const SettingsScreen(),
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), brightness),
      ),
      surfaceSize: phoneWindow,
      overrides: [
        ...appDataOverrides(),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
      ],
    );
    await settle(tester);
  }

  Future<void> matches(String name) => expectLater(
    goldenImage(find.byType(SettingsScreen)),
    matchesGoldenFile('goldens/settings_$name.png'),
  );

  for (final brightness in Brightness.values) {
    testWidgets('the settings, ${brightness.name}', (tester) async {
      await pump(tester, brightness: brightness);

      await matches(brightness.name);
    });
  }

  testWidgets('the data section and the footer', (tester) async {
    await pump(tester);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await settle(tester);

    await matches('end');
  });
}
