@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_pebble.dart';
import 'package:momentum/src/features/today/presentation/screens/today_screen.dart';

import '../helpers/app_data_overrides.dart';
import '../helpers/fixed_clock.dart';
import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';
import '../helpers/sequential_id_generator.dart';
import '../helpers/use_window.dart';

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

  Future<void> pump(
    WidgetTester tester, {
    Brightness brightness = Brightness.light,
    bool data = true,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      Scaffold(
        body: TodayScreen(
          onNewTask: () {},
          onNewHabit: () {},
          habitBuilder: (habit) => HabitPebble(habit: habit, onOpen: () {}),
        ),
      ),
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), brightness),
      ),
      surfaceSize: phoneWindow,
      overrides: appDataOverrides(
        tasks: data ? tasks : const [],
        habits: data ? habits : const [],
      ),
    );
    await ProviderScope.containerOf(tester.element(find.byType(TodayScreen)))
        .read(appDataProvider.future);
    await settle(tester);
  }

  Future<void> matches(String name) => expectLater(
    goldenImage(find.byType(TodayScreen)),
    matchesGoldenFile('goldens/today_$name.png'),
  );

  for (final brightness in Brightness.values) {
    testWidgets('a day with data, ${brightness.name}', (tester) async {
      await pump(tester, brightness: brightness);

      await matches(brightness.name);
    });
  }

  testWidgets('the end of the day page', (tester) async {
    await pump(tester);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await settle(tester);

    await matches('end');
  });

  testWidgets('a new install', (tester) async {
    await pump(tester, data: false);

    await matches('welcome');
  });
}
