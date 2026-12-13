@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/home_shell.dart';

import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('create menu open, ${brightness.name}', (tester) async {
      tester.platformDispatcher.localesTestValue = [const Locale('pt')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await pumpGolden(
        tester,
        const HomeShell(),
        theme: AppTheme.build(
          AppTheme.scheme(const Color(0xFF0B57D0), brightness),
        ),
      );

      await tester.tap(find.byTooltip('Criar'));
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(HomeShell),
        matchesGoldenFile('goldens/shell_create_menu_${brightness.name}.png'),
      );
    });
  }

  for (final (name, size) in const [
    ('tablet', Size(800, 1280)),
    ('landscape', Size(1280, 800)),
    ('phone_landscape', Size(915, 412)),
  ]) {
    testWidgets('shell on $name', (tester) async {
      tester.platformDispatcher.localesTestValue = [const Locale('pt')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await pumpGolden(
        tester,
        const HomeShell(),
        theme: AppTheme.build(
          AppTheme.scheme(const Color(0xFF0B57D0), Brightness.light),
        ),
        surfaceSize: size,
      );

      await expectLater(
        find.byType(HomeShell),
        matchesGoldenFile('goldens/shell_$name.png'),
      );
    });
  }
}
