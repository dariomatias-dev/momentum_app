import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/habit_editor_sheet.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/settle_toast.dart';
import '../../../../helpers/use_window.dart';

final DateTime _today = Dates.dayOf(testNow);
final DateTime _yesterday = Dates.addDays(_today, -1);

Habit _habit({int target = 1, Set<String> completions = const {}}) => Habit(
  id: 'h',
  name: 'Water',
  createdAt: Dates.addDays(_today, -30),
  target: target,
  completions: completions,
  reminder: 480,
);

void main() {
  Future<ProviderContainer> pump(WidgetTester tester, Habit habit) {
    useWindow(tester, const Size(412, 1800));
    return pumpWithData(
      tester,
      const HabitDetailScreen(habitId: 'h'),
      overrides: appDataOverrides(habits: [habit]),
    );
  }

  Future<void> frames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Habit stored(ProviderContainer container) =>
      container.read(habitsViewModelProvider).single;

  testWidgets('shows the streak, the record and the rate', (tester) async {
    await pump(tester, _habit(completions: {Dates.key(_yesterday)}));

    expect(find.text('Water'), findsWidgets);
    expect(find.text('Every day · 08:00'), findsOneWidget);
    expect(find.text('day in\na row'), findsOneWidget);
    expect(find.text('Record in days'), findsOneWidget);
    expect(find.text('30-day rate'), findsOneWidget);
    expect(find.text('3%'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('By weekday (8 weeks)'), findsOneWidget);
    expect(find.byType(SpringBarChart), findsOneWidget);
  });

  testWidgets('tapping a past day corrects the history, with undo', (
    tester,
  ) async {
    final container = await pump(tester, _habit());
    final calendar = tester.widget<CalendarHeatmap>(
      find.byType(CalendarHeatmap),
    );

    calendar.onTapDay!(_yesterday);
    await frames(tester);
    expect(stored(container).isDoneOn(_yesterday), isTrue);
    expect(find.text('day in\na row'), findsOneWidget);
    expect(find.text('Dec 7 marked as done'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect(stored(container).isDoneOn(_yesterday), isFalse);
    await settleToast(tester);
  });

  testWidgets('holding a day takes it off', (tester) async {
    final container = await pump(tester, _habit());

    tester
        .widget<CalendarHeatmap>(find.byType(CalendarHeatmap))
        .onLongPressDay!(_yesterday);
    await frames(tester);

    expect(stored(container).isSkippedOn(_yesterday), isTrue);
    await settleToast(tester);
  });

  testWidgets('days are described to screen readers', (tester) async {
    await pump(tester, _habit(completions: {Dates.key(_yesterday)}));
    final label = tester
        .widget<CalendarHeatmap>(find.byType(CalendarHeatmap))
        .dayLabel!;

    expect(label(_yesterday), 'Dec 7, done');
    expect(label(_today), 'Dec 8, not done');
  });

  testWidgets('a finished counter starts over today', (tester) async {
    final container = await pump(
      tester,
      _habit(target: 2, completions: {Dates.key(_today)}),
    );

    await tester.tap(find.text('Start over today'));
    await frames(tester);

    expect(stored(container).countOn(_today), 0);
    expect(find.text('Add · 0/2'), findsOneWidget);
  });

  testWidgets('a step can be added, taken back and the day taken off', (
    tester,
  ) async {
    final container = await pump(tester, _habit(target: 3));

    await tester.tap(find.text('Add · 0/3'));
    await frames(tester);
    await settleToast(tester);
    await tester.tap(find.text('One less'));
    await frames(tester);
    expect(stored(container).countOn(_today), 0);

    await tester.tap(find.text('Day off today'));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isTrue);
    await settleToast(tester);
    await tester.tap(find.text('Remove day off'));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isFalse);
    await settleToast(tester);
  });

  testWidgets('opens the editor', (tester) async {
    await pump(tester, _habit());

    await tester.tap(find.byTooltip('Edit habit'));
    await frames(tester);

    expect(find.byType(HabitEditorSheet), findsOneWidget);
  });
}
