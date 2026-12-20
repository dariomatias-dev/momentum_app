import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/settle_toast.dart';

final DateTime _today = Dates.dayOf(testNow);

Habit _habit({
  int target = 1,
  Set<int> weekdays = const {1, 2, 3, 4, 5, 6, 7},
  Set<String> completions = const {},
}) => Habit(
  id: 'h',
  name: 'Water',
  createdAt: Dates.addDays(_today, -10),
  target: target,
  unit: target > 1 ? 'glasses' : '',
  weekdays: weekdays,
  completions: completions,
);

// Follows the habit, as the screen that lists the cards does.
class _Host extends ConsumerWidget {
  const new(this.onOpen);

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: Column(
      children: [
        for (final habit in ref.watch(habitsViewModelProvider))
          HabitCard(habit: habit, streak: 0, onOpen: onOpen),
      ],
    ),
  );
}

void main() {
  var opened = 0;

  Future<ProviderContainer> pump(WidgetTester tester, Habit habit) {
    opened = 0;
    return pumpWithData(
      tester,
      _Host(() => opened++),
      overrides: appDataOverrides(habits: [habit]),
    );
  }

  Habit stored(ProviderContainer container) =>
      container.read(habitsViewModelProvider).single;

  Future<void> frames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('tapping the avatar checks today and takes it back', (
    tester,
  ) async {
    final container = await pump(tester, _habit());

    await tester.tap(find.bySemanticsLabel('Mark Water as done today'));
    await frames(tester);
    expect(stored(container).isDoneOn(_today), isTrue);
    expect(find.text('Water done for today'), findsOneWidget);
    await settleToast(tester);

    await tester.tap(find.bySemanticsLabel('Uncheck Water today'));
    await frames(tester);
    expect(stored(container).isDoneOn(_today), isFalse);
  });

  testWidgets('the toast says the streak and undoes the check', (tester) async {
    final yesterday = Dates.key(Dates.addDays(_today, -1));
    final container = await pump(tester, _habit(completions: {yesterday}));

    await tester.tap(find.byType(HabitGlyph));
    await frames(tester);
    expect(find.text('Water · 2 days in a row'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect(stored(container).completions, {yesterday});
    await settleToast(tester);
  });

  testWidgets('a counter adds a step at a time until the goal', (tester) async {
    final container = await pump(tester, _habit(target: 3));
    expect(find.text('Today: 0/3 glasses'), findsOneWidget);

    await tester.tap(find.byType(HabitGlyph));
    await frames(tester);
    expect(find.text('Today: 1/3 glasses'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Water · 1/3 glasses'), findsOneWidget);
    expect(stored(container).ratioOn(_today), closeTo(1 / 3, 0.001));
    await settleToast(tester);

    for (var step = 0; step < 2; step++) {
      await tester.tap(find.byType(HabitGlyph));
      await frames(tester);
      await settleToast(tester);
    }
    expect(stored(container).isDoneOn(_today), isTrue);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('holding the card takes today off and brings it back', (
    tester,
  ) async {
    final container = await pump(tester, _habit(target: 3));

    await tester.longPress(find.text('Water'));
    await frames(tester);
    expect(find.text('Undo one step'), findsNothing);
    await tester.tap(find.text('Day off today'));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isTrue);
    expect(find.text('Day off marked. The streak goes on.'), findsOneWidget);
    expect(find.text('Day off today · Every day'), findsOneWidget);
    await settleToast(tester);

    await tester.tap(find.byType(HabitGlyph));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isFalse);
    expect(find.text('Day off removed'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isTrue);
    await settleToast(tester);
  });

  testWidgets('the menu takes one step back and opens the habit', (
    tester,
  ) async {
    final container = await pump(tester, _habit(target: 3));
    await tester.tap(find.byType(HabitGlyph));
    await frames(tester);
    await settleToast(tester);

    await tester.longPress(find.text('Water'));
    await frames(tester);
    await tester.tap(find.text('Undo one step'));
    await frames(tester);
    expect(stored(container).countOn(_today), 0);

    await tester.longPress(find.text('Water'));
    await frames(tester);
    await tester.tap(find.text('View details'));
    await frames(tester);
    expect(opened, 1);
  });

  testWidgets('a habit not due today says so and opens on tap', (tester) async {
    await pump(tester, _habit(weekdays: {DateTime.saturday, DateTime.sunday}));

    expect(find.text('Not scheduled today · Weekends'), findsOneWidget);
    await tester.longPress(find.text('Water'));
    await frames(tester);
    expect(find.text('Day off today'), findsNothing);
    await tester.binding.handlePopRoute();
    await frames(tester);
    await tester.tap(find.text('Water'));
    expect(opened, 1);
  });

  testWidgets('shows the streak once there is one', (tester) async {
    await pumpWithData(
      tester,
      Scaffold(
        body: HabitCard(habit: _habit(), streak: 4, onOpen: () {}),
      ),
      overrides: appDataOverrides(),
    );

    expect(find.byType(StatusPill), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('4-day streak')), findsOneWidget);
  });
}
