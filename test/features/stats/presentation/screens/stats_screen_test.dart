import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievements_grid.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/presentation/screens/stats_screen.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/habit_consistency_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/stat_tile.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/week_card.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/use_window.dart';

final DateTime _today = Dates.dayOf(testNow);

final _habit = Habit(
  id: 'h',
  name: 'Water',
  createdAt: Dates.addDays(_today, -5),
  completions: {Dates.key(_today), Dates.key(Dates.addDays(_today, -1))},
);

final _task = Task(
  id: 't',
  title: 'a task',
  completedAt: testNow,
  createdAt: _today,
);

void main() {
  final opened = <String>[];

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(412, 3000),
    bool data = true,
  }) async {
    opened.clear();
    useWindow(tester, size);
    await pumpWithData(
      tester,
      Scaffold(
        body: StatsScreen(
          onOpenHabit: opened.add,
          achievementsBuilder: (items) => AchievementsGrid(achievements: items),
        ),
      ),
      overrides: appDataOverrides(
        tasks: data ? [_task] : [],
        habits: data ? [_habit] : [],
      ),
    );
  }

  List<int> tiles(WidgetTester tester) => [
    for (final tile in tester.widgetList<StatTile>(find.byType(StatTile)))
      tile.value,
  ];

  testWidgets('shows the numbers and every chart', (tester) async {
    await pump(tester);

    expect(find.text('Stats'), findsOneWidget);
    expect(tiles(tester), [1, 2]);
    for (final title in [
      'This week',
      'Achievements · 1/9',
      'Activity (18 weeks)',
      'Categories · 30 days',
      'Habit consistency · 30 days',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.byType(WeekCard), findsOneWidget);
  });

  testWidgets('the streak and a consistency row open the habit', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.text('longest active\nstreak'));
    await tester.tap(
      find.descendant(
        of: find.byType(HabitConsistencyCard),
        matching: find.text('Water'),
      ),
    );

    expect(opened, ['h', 'h']);
  });

  testWidgets('without data, leaves out what has nothing to say', (
    tester,
  ) async {
    await pump(tester, data: false);

    expect(tiles(tester), [0, 0]);
    expect(find.byType(WeekCard), findsNothing);
    expect(find.byType(HabitConsistencyCard), findsNothing);
    await tester.tap(find.text('longest active\nstreak'));
    expect(opened, isEmpty);
  });

  testWidgets('a wide window shows two columns', (tester) async {
    await pump(tester, size: const Size(1000, 2000));

    expect(
      tester.getTopLeft(find.text('Categories · 30 days')).dx,
      greaterThan(tester.getTopLeft(find.text('This week')).dx),
    );
  });
}
