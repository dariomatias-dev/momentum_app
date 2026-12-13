import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/reminders/domain/reminder.dart';
import 'package:momentum/src/features/reminders/domain/reminder_planner.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _today = DateTime(2026, 12, 2); // A Wednesday.
final _now = DateTime(2026, 12, 2, 8);
const _on = AppSettings(notifications: true);

Task _task(String id, {DateTime? due, int? time, bool remind = true}) => Task(
  id: id,
  title: id,
  due: due,
  time: time,
  remind: remind,
  createdAt: _today,
);

void main() {
  final tasks = [
    _task('a', due: _today, time: 600),
    _task('b', due: _today),
    _task('past', due: Dates.addDays(_today, -1)),
    _task('quiet', due: _today, remind: false),
    _task('someday'),
    _task('done', due: _today).copyWith(completedAt: _now),
  ];
  final habits = [
    Habit(
      id: 'h',
      name: 'h',
      weekdays: const {1, 3},
      reminder: 420,
      createdAt: _today,
    ),
    Habit(id: 'silent', name: 'x', createdAt: _today),
  ];

  test('plans nothing while notifications are off', () {
    expect(
      ReminderPlanner.plan(tasks, habits, const AppSettings(), _now),
      isEmpty,
    );
  });

  test('plans habits, future tasks and the summary', () {
    final plan = ReminderPlanner.plan(tasks, habits, _on, _now);

    expect(plan.map((reminder) => reminder.key), [
      'habit:h:1',
      'habit:h:3',
      'task:b',
      'task:a',
      'summary',
    ]);
    expect(
      plan.first,
      Reminder.habit(habit: habits.first, weekday: 1, minutes: 420),
    );
    expect(
      plan[2],
      Reminder.task(task: tasks[1], at: DateTime(2026, 12, 2, 9)),
    );
    expect(
      plan.last,
      const Reminder.summary(weekday: DateTime.sunday, minutes: 1140),
    );
  });

  test('the summary can be turned off', () {
    final settings = _on.copyWith(weeklySummary: false);

    expect(ReminderPlanner.plan([], [], settings, _now), isEmpty);
  });

  test('keeps only the nearest task reminders', () {
    final many = [
      for (var day = 60; day > 0; day--)
        _task('$day', due: Dates.addDays(_today, day)),
    ];

    final plan = ReminderPlanner.plan(
      many,
      [],
      _on.copyWith(weeklySummary: false),
      _now,
    );

    expect(plan.map((reminder) => reminder.key), [
      for (var day = 1; day <= 40; day++) 'task:$day',
    ]);
  });
}
