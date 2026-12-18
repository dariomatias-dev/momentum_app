import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/streak_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';

import 'helpers/app_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a day off keeps the streak of a finished counter', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    // A Sunday; the test goes on two days later.
    var now = DateTime(2026, 12, 6, 10);
    final first = now;
    final container = await launchApp(tester, clock: () => now);

    Future<Habit> stored() async {
      await container.read(habitsViewModelProvider.notifier).flush();
      return (await container.read(habitRepositoryProvider).loadAll()).single;
    }

    await tester.create('Novo hábito');
    for (var step = 1; step < 8; step++) {
      await tester.tapOn(find.byTooltip('Aumentar meta'));
    }
    await tester.enterText(find.byType(TextField).last, 'copos');
    await tester.ensureVisible(find.byType(TextField).first);
    await tester.settle();
    await tester.enterText(find.byType(TextField).first, 'Beber água');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.settle();
    expect((await stored()).target, 8);

    await tester.openTab('Hábitos');
    final glyph = find.descendant(
      of: find.byType(HabitCard),
      matching: find.byType(HabitGlyph),
    );
    for (var glass = 0; glass < 8; glass++) {
      await tester.tapOn(glyph);
    }
    expect((await stored()).isDoneOn(first), isTrue);

    now = DateTime(2026, 12, 8, 10);
    container.invalidate(currentDayProvider);
    await tester.settle();
    await tester.tapOn(find.text('Beber água'));

    int streak() => tester
        .widget<AnimatedNumber>(
          find.descendant(
            of: find.byType(StreakSection),
            matching: find.byType(AnimatedNumber),
          ),
        )
        .value
        .toInt();
    expect(streak(), 0);

    final yesterday = DateTime(2026, 12, 7);
    final l10n = lookupAppLocalizations(const Locale('pt'));
    await tester.ensureVisible(find.byType(CalendarHeatmap));
    await tester.settle();
    tester.semantics.longPress(
      find.semantics.byLabel(l10n.habitDayOpen(l10n.dayMonth(yesterday))),
    );
    await tester.settle();

    expect((await stored()).isSkippedOn(yesterday), isTrue);
    // Back up: the card left the screen, and the list let go of it.
    await tester.drag(
      find.byType(CustomScrollView).last,
      const Offset(0, 5000),
    );
    await tester.settle();
    expect(streak(), 1);
    semantics.dispose();
  });
}
