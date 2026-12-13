import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/presentation/view_models/stats_view_model.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';

final DateTime _today = Dates.dayOf(testNow);

DateTime _ago(int days) => Dates.addDays(_today, -days);

Task _done(String id, int back, [TaskCategory? category]) => Task(
  id: id,
  title: id,
  category: category ?? TaskCategory.personal,
  completedAt: _ago(back).add(const Duration(hours: 9)),
  createdAt: _ago(60),
);

Habit _habit(String id, {List<int> done = const []}) => Habit(
  id: id,
  name: id,
  createdAt: _ago(9),
  completions: {for (final back in done) Dates.key(_ago(back))},
);

void main() {
  Future<ProviderContainer> load({
    List<Task> tasks = const [],
    List<Habit> habits = const [],
  }) async {
    final container = ProviderContainer(
      overrides: appDataOverrides(tasks: tasks, habits: habits),
    );
    addTearDown(container.dispose);
    container.listen(statsStateProvider, (_, _) {});
    await container.read(appDataProvider.future);
    return container;
  }

  test('sums up the tasks and the habits of the last days', () async {
    final container = await load(
      tasks: [
        _done('a', 0, TaskCategory.work),
        _done('b', 1, TaskCategory.work),
        _done('c', 1),
        _done('d', 20),
        _done('e', 40),
      ],
      habits: [
        _habit('seldom', done: [1]),
        _habit('often', done: [0, 1, 2]),
      ],
    );
    final stats = container.read(statsStateProvider);

    expect(stats.week, [0, 0, 0, 0, 0, 2, 1]);
    expect(stats.weekTotal, 3);
    expect(stats.done30, 4);
    expect(stats.categories[TaskCategory.work], 2);
    expect(stats.categories[TaskCategory.personal], 2);
    expect(stats.bestStreak, 3);
    expect(stats.streakHabit!.id, 'often');
    expect(
      [for (final (habit, _) in stats.habitRates) habit.id],
      ['often', 'seldom'],
    );
    expect(stats.activity, hasLength(7 * statsHeatmapWeeks));
    // Yesterday: two tasks and two habits, the busiest day.
    expect(stats.maxActivity, 4);
    expect(stats.intensity(_ago(1)), 1);
    expect(stats.activityOn(_ago(0)), 2);
    expect(stats.activityOn(_ago(-1)), 0);
    expect(stats.activityOn(_ago(7 * statsHeatmapWeeks)), 0);
  });

  test('lists the milestones reached first, then the closest ones', () async {
    final container = await load(
      habits: [
        _habit('a', done: [0]),
        _habit('b'),
        _habit('c'),
      ],
    );
    final ids = [
      for (final item in container.read(statsStateProvider).achievements)
        item.id,
    ];

    // Three habits reach the first milestone.
    expect(ids.first, 'habits3');
    // A streak of 1 of 7 is closer than 1 of 30.
    expect(ids.indexOf('streak7'), lessThan(ids.indexOf('streak30')));
  });

  test('there is something to show with nothing stored', () async {
    final stats = (await load()).read(statsStateProvider);

    expect(stats.streakHabit, isNull);
    expect(stats.bestStreak, 0);
    expect(stats.maxActivity, 1);
    expect(stats.intensity(_today), 0);
    expect(stats.weekSummary.isEmpty, isTrue);
  });
}
