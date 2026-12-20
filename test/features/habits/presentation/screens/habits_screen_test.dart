import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/screens/habits_screen.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_summary.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/use_window.dart';

final DateTime _today = Dates.dayOf(testNow);
final String _yesterday = Dates.key(Dates.addDays(_today, -1));

Habit _habit(String name, {bool done = false, bool streak = false}) => Habit(
  id: name,
  name: name,
  createdAt: Dates.addDays(_today, -10),
  completions: {if (done) Dates.key(_today), if (streak) _yesterday},
);

void main() {
  var created = 0;
  final opened = <String>[];

  Future<ProviderContainer> pump(WidgetTester tester, List<Habit> habits) {
    created = 0;
    opened.clear();
    return pumpWithData(
      tester,
      Scaffold(
        body: HabitsScreen(
          onNewHabit: () => created++,
          onOpenHabit: opened.add,
        ),
      ),
      overrides: appDataOverrides(habits: habits),
    );
  }

  Future<void> frames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  List<String> cards(WidgetTester tester) => [
    for (final card in tester.widgetList<HabitCard>(find.byType(HabitCard)))
      card.habit.name,
  ];

  testWidgets('without habits, it offers to create one', (tester) async {
    useWindow(tester);
    await pump(tester, []);

    expect(find.text('Small steps, every day'), findsOneWidget);
    expect(find.byType(HabitsSummary), findsNothing);
    await tester.tap(find.text('Create habit'));
    expect(created, 1);
  });

  testWidgets('sums up today and the longest running streak', (tester) async {
    useWindow(tester);
    await pump(tester, [
      _habit('Read', done: true, streak: true),
      _habit('Run'),
    ]);

    expect(
      find.descendant(
        of: find.byType(HabitsSummary),
        matching: find.text('/ 2 today'),
      ),
      findsOneWidget,
    );
    expect(tester.widget<AnimatedNumber>(find.byType(AnimatedNumber)).value, 1);
    expect(find.text('2 days'), findsOneWidget);
    expect(cards(tester), ['Read', 'Run']);
  });

  testWidgets('tapping the summary shows what is left, and back', (
    tester,
  ) async {
    useWindow(tester);
    await pump(tester, [_habit('Read', done: true), _habit('Run')]);

    await tester.tap(find.byType(HabitsSummary));
    await frames(tester);
    expect(cards(tester), ['Run']);
    expect(find.text('Results · 1'), findsOneWidget);

    await tester.tap(find.byType(HabitsSummary));
    await frames(tester);
    expect(cards(tester), ['Read', 'Run']);
  });

  testWidgets('searches and filters, and says when nothing matches', (
    tester,
  ) async {
    useWindow(tester);
    await pump(tester, [_habit('Read', done: true), _habit('Run')]);

    final done = find.widgetWithText(ChoiceChip, 'Done today');
    await tester.ensureVisible(done);
    await frames(tester);
    await tester.tap(done);
    await frames(tester);
    expect(cards(tester), ['Read']);
    expect(find.byTooltip('Reorder habits'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zz');
    await frames(tester);
    expect(cards(tester), isEmpty);
    expect(find.text('No habits here'), findsOneWidget);
  });

  testWidgets('reorders the habits and opens one', (tester) async {
    useWindow(tester);
    final container = await pump(tester, [_habit('Read'), _habit('Run')]);

    await tester.tap(find.byTooltip('Reorder habits'));
    await frames(tester);
    final handle = find.byIcon(Icons.drag_handle_rounded).first;
    final drag = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    for (var step = 0; step < 5; step++) {
      await drag.moveBy(const Offset(0, 20));
      await tester.pump(const Duration(milliseconds: 100));
    }
    await drag.up();
    await frames(tester);
    await tester.tap(find.text('Save order'));
    await frames(tester);

    expect(
      [for (final habit in container.read(habitsViewModelProvider)) habit.id],
      ['Run', 'Read'],
    );
    await tester.tap(find.text('Read'));
    expect(opened, ['Read']);
  });

  testWidgets('a wide window puts the cards side by side', (tester) async {
    useWindow(tester, const Size(1000, 900));
    await pump(tester, [_habit('Read'), _habit('Run')]);

    final first = tester.getTopLeft(find.byType(HabitCard).first);
    final second = tester.getTopLeft(find.byType(HabitCard).last);
    expect(second.dy, first.dy);
    expect(second.dx, greaterThan(first.dx));
  });

  testWidgets('unfolding the device keeps the search', (tester) async {
    useWindow(tester);
    await pump(tester, [_habit('Read'), _habit('Run')]);
    await tester.enterText(find.byType(SearchBar), 'Rea');
    await frames(tester);

    tester.view.physicalSize = const Size(852, 883);
    await frames(tester);

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      'Rea',
    );
    expect(find.byType(HabitCard), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(SearchBar)).dx,
      greaterThan(tester.getTopRight(find.byType(HabitsSummary)).dx),
    );
  });
}
