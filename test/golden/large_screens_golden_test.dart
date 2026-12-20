@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';

import '../helpers/app_data_overrides.dart';
import '../helpers/fixed_clock.dart';
import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';
import '../helpers/sequential_id_generator.dart';

// Past the delayed entrances and their animations. Some shapes never stop,
// so there is no settling.
Future<void> settle(WidgetTester tester) async {
  for (var frame = 0; frame < 30; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final sample = SampleData(
    now: testNow,
    ids: SequentialIdGenerator(),
    texts: sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  );
  final tasks = sample.tasks();
  final habits = sample.habits();

  Future<ProviderContainer> pump(
    WidgetTester tester,
    Widget screen,
    Size size,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      screen,
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), Brightness.light),
      ),
      surfaceSize: size,
      overrides: [
        ...appDataOverrides(tasks: tasks, habits: habits),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
        remindersSupportedProvider.overrideWithValue(true),
      ],
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byWidget(screen)),
    );
    await container.read(appDataProvider.future);
    await settle(tester);
    return container;
  }

  for (final (name, size) in const [
    ('foldable', Size(852, 883)),
    ('portrait', Size(800, 1280)),
    ('landscape', Size(1280, 800)),
    ('phone_landscape', Size(915, 412)),
  ]) {
    Future<void> matches(String screen) => expectLater(
      goldenImage(find.byType(MaterialApp)),
      matchesGoldenFile('goldens/large_${name}_$screen.png'),
    );

    testWidgets('the tabs on $name', (tester) async {
      final container = await pump(tester, const HomeShell(), size);
      for (final destination in HomeDestination.values) {
        container.read(homeTabProvider.notifier).select(destination);
        await settle(tester);
        await matches(destination.name);
      }
    });

    testWidgets('a habit on $name', (tester) async {
      await pump(tester, HabitDetailScreen(habitId: habits[1].id), size);
      await matches('habit_detail');
    });

    testWidgets('the settings on $name', (tester) async {
      await pump(tester, const SettingsScreen(), size);
      await matches('settings');
    });
  }
}
