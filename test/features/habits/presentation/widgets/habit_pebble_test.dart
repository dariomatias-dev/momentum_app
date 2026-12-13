import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_pebble.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/settle_toast.dart';

final DateTime _today = Dates.dayOf(testNow);

// Follows the habit, as the section that lists them does.
class _Host extends ConsumerWidget {
  const new(this.onOpen);

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: Column(
      children: [
        for (final habit in ref.watch(habitsViewModelProvider))
          HabitPebble(habit: habit, onOpen: onOpen),
      ],
    ),
  );
}

void main() {
  var opened = 0;

  Future<ProviderContainer> pump(WidgetTester tester, {int target = 1}) {
    opened = 0;
    return pumpWithData(
      tester,
      _Host(() => opened++),
      overrides: appDataOverrides(
        habits: [
          Habit(id: 'h', name: 'Water', createdAt: _today, target: target),
        ],
      ),
    );
  }

  Future<void> frames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Habit stored(ProviderContainer container) =>
      container.read(habitsViewModelProvider).single;

  testWidgets('tapping checks the habit and says its state', (tester) async {
    final container = await pump(tester);
    expect(
      find.bySemanticsLabel(
        RegExp('Water, pending today. Tap to toggle, hold for more options.'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Water'));
    await frames(tester);

    expect(stored(container).isDoneOn(_today), isTrue);
    expect(find.bySemanticsLabel(RegExp('Water, done today')), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('a counter adds a step, and holding takes the day off', (
    tester,
  ) async {
    final container = await pump(tester, target: 3);
    expect(
      find.bySemanticsLabel(RegExp('Water, 0/3. Tap to add')),
      findsOneWidget,
    );

    await tester.tap(find.text('Water'));
    await frames(tester);
    expect(stored(container).countOn(_today), 1);
    await settleToast(tester);

    await tester.longPress(find.text('Water'));
    await frames(tester);
    await tester.tap(find.text('Day off today'));
    await frames(tester);
    expect(
      find.bySemanticsLabel(RegExp('Water, day off today')),
      findsOneWidget,
    );
    await settleToast(tester);

    // A tap on a day off brings it back.
    await tester.tap(find.text('Water'));
    await frames(tester);
    expect(stored(container).isSkippedOn(_today), isFalse);
    await settleToast(tester);
  });

  testWidgets('the menu opens the habit', (tester) async {
    await pump(tester);

    await tester.longPress(find.text('Water'));
    await frames(tester);
    await tester.tap(find.text('View details'));
    await frames(tester);

    expect(opened, 1);
  });
}
