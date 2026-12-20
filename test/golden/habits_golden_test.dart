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
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/habits/presentation/screens/habits_screen.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';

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
  final habits = SampleData(
    now: testNow,
    ids: SequentialIdGenerator(),
    texts: sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  ).habits();

  Widget list() => Scaffold(
    body: HabitsScreen(onNewHabit: () {}, onOpenHabit: (_) {}),
  );

  Future<void> pump(
    WidgetTester tester,
    Widget screen, {
    Brightness brightness = Brightness.light,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      screen,
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), brightness),
      ),
      surfaceSize: phoneWindow,
      overrides: appDataOverrides(habits: habits),
    );
    await ProviderScope.containerOf(tester.element(find.byWidget(screen)))
        .read(appDataProvider.future);
    await settle(tester);
  }

  // The whole window, so that sheets and dialogs are part of it.
  Future<void> matches(String name) => expectLater(
    goldenImage(find.byType(MaterialApp)),
    matchesGoldenFile('goldens/habits_$name.png'),
  );

  for (final brightness in Brightness.values) {
    testWidgets('the list, ${brightness.name}', (tester) async {
      await pump(tester, list(), brightness: brightness);

      await matches(brightness.name);
    });
  }

  testWidgets('the quick actions of a habit', (tester) async {
    await pump(tester, list());

    await tester.longPress(find.byType(HabitCard).first);
    await settle(tester);

    await matches('menu');
  });

  testWidgets('the detail of a habit, top and end', (tester) async {
    await pump(tester, HabitDetailScreen(habitId: habits.first.id));

    await matches('detail');

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await settle(tester);
    await matches('detail_end');
  });

  testWidgets('the question before deleting', (tester) async {
    await pump(tester, HabitDetailScreen(habitId: habits.first.id));

    await tester.tap(find.byTooltip('Mais opções'));
    await settle(tester);
    await tester.tap(find.text('Excluir hábito'));
    await settle(tester);

    await matches('delete');
  });
}
