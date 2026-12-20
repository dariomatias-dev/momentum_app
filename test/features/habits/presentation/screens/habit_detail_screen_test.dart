import 'package:app_ui/app_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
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
  Future<ProviderContainer> pump(
    WidgetTester tester,
    Habit habit, {
    bool reminders = true,
  }) {
    useWindow(tester, const Size(412, 1800));
    return pumpWithData(
      tester,
      const HabitDetailScreen(habitId: 'h'),
      overrides: [
        ...appDataOverrides(habits: [habit]),
        remindersSupportedProvider.overrideWithValue(reminders),
      ],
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

  testWidgets('shows no time where no reminder can ring', (tester) async {
    await pump(tester, _habit(), reminders: false);

    expect(find.text('Every day'), findsOneWidget);
    await tester.tap(find.byTooltip('More options'));
    await frames(tester);
    await tester.tap(find.text('Delete habit'));
    await frames(tester);
    expect(find.byIcon(Icons.notifications_off_rounded), findsNothing);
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

  Future<ProviderContainer> askToDelete(WidgetTester tester) async {
    final container = await pump(
      tester,
      _habit(completions: {Dates.key(_yesterday)}),
    );
    await tester.tap(find.byTooltip('More options'));
    await frames(tester);
    await tester.tap(find.text('Delete habit'));
    await frames(tester);
    return container;
  }

  testWidgets('cancelling the deletion changes nothing', (tester) async {
    final container = await askToDelete(tester);

    expect(find.text('Delete habit?'), findsOneWidget);
    expect(find.text('1 day logged'), findsOneWidget);
    expect(find.text('Current streak of 1 day'), findsOneWidget);
    expect(find.text('Reminder turned off'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await frames(tester);

    expect(container.read(habitsViewModelProvider), hasLength(1));
  });

  testWidgets('a deleted habit comes back with its history', (tester) async {
    final container = await askToDelete(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await frames(tester);
    expect(container.read(habitsViewModelProvider), isEmpty);
    expect(find.text('Habit “Water” deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect(stored(container).completions, {Dates.key(_yesterday)});
    await settleToast(tester);
  });

  testWidgets('a wide window puts the history beside the summary', (
    tester,
  ) async {
    await pump(tester, _habit());
    tester.view.physicalSize = const Size(1200, 800);
    await frames(tester);

    final calendar = tester.getRect(find.byType(CalendarHeatmap));
    expect(
      calendar.left,
      greaterThan(tester.getTopRight(find.text('Record in days')).dx),
    );
    expect(calendar.bottom, lessThan(800));
  });

  testWidgets('an open foldable shows the labels of the numbers whole', (
    tester,
  ) async {
    await pump(tester, _habit());
    tester.view.physicalSize = const Size(852, 883);
    await frames(tester);

    for (final label in ['Record in days', '30-day rate']) {
      expect(
        tester
            .renderObject<RenderParagraph>(find.text(label))
            .didExceedMaxLines,
        isFalse,
      );
    }
  });

  testWidgets('the avatar flies back only while it is in sight', (
    tester,
  ) async {
    await pump(tester, _habit());
    tester.view.physicalSize = const Size(412, 700);
    await frames(tester);

    bool flies() => tester
        .widget<HeroMode>(
          find
              .ancestor(of: find.byType(Hero), matching: find.byType(HeroMode))
              .first,
        )
        .enabled;

    expect(flies(), isTrue);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -200));
    await frames(tester);
    expect(find.byType(Hero), findsOneWidget);
    expect(flies(), isFalse);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, 400));
    await frames(tester);
    expect(flies(), isTrue);
  });
}
