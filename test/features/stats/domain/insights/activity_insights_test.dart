import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/activity_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

final _today = DateTime(2026, 11, 30); // A Monday.
DateTime _ago(int days) => Dates.addDays(_today, -days);

Task _done(DateTime? completedAt, [TaskCategory? category]) => Task(
  id: 'a',
  title: 'a',
  createdAt: _ago(90),
  completedAt: completedAt,
  category: category ?? TaskCategory.personal,
);

Habit _habit(List<int> done) => Habit(
  id: 'h',
  name: 'x',
  completions: {for (final day in done) Dates.key(_ago(day))},
  createdAt: _ago(30),
);

void main() {
  final tasks = [
    _done(_today.add(const Duration(hours: 22)), TaskCategory.work),
    _done(_ago(6)),
    _done(_ago(7)),
    _done(_ago(40)),
    _done(null),
  ];

  test('completed tasks are bucketed by day', () {
    expect(ActivityInsights.completedPerDay(tasks, _today, 7), [
      1,
      0,
      0,
      0,
      0,
      0,
      1,
    ]);
    expect(ActivityInsights.tasksCompleted(tasks), 4);
  });

  test('activity adds habit completions', () {
    expect(
      ActivityInsights.activity(
        tasks,
        [
          _habit([0, 5, 9]),
        ],
        _today,
        7,
      ),
      [1, 1, 0, 0, 0, 0, 2],
    );
  });

  test('categories count the recent completions', () {
    final counts = ActivityInsights.categoryBreakdown(tasks, _today);

    expect(counts[TaskCategory.work], 1);
    expect(counts[TaskCategory.personal], 2);
    expect(counts[TaskCategory.health], 0);
  });

  test('a perfect day has every due habit done', () {
    expect(
      ActivityInsights.perfectDays([
        _habit([0, 1, 2]),
        _habit([1, 2, 3]),
      ], _today),
      2,
    );
    expect(ActivityInsights.perfectDays([], _today), 0);
  });

  test('the best weekday has the most activity', () {
    expect(
      ActivityInsights.bestWeekday([], [
        _habit([0, 7, 1]),
      ], _today),
      DateTime.monday,
    );
    expect(ActivityInsights.bestWeekday([], [], _today), isNull);
  });
}
