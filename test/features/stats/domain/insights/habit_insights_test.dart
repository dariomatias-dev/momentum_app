import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';

final _today = DateTime(2026, 11, 30); // A Monday.
DateTime _ago(int days) => Dates.addDays(_today, -days);

Habit _habit({
  Set<int> days = const {1, 2, 3, 4, 5, 6, 7},
  List<int> done = const [],
}) => Habit(
  id: 'h',
  name: 'Read',
  weekdays: days,
  completions: {for (final day in done) Dates.key(_ago(day))},
  createdAt: _ago(30),
);

int _streak(Habit habit) => HabitInsights.currentStreak(habit, _today);

void main() {
  test('unfinished today does not break the streak', () {
    expect(_streak(_habit(done: [1, 2, 3])), 3);
  });

  test('done today extends the streak', () {
    expect(_streak(_habit(done: [0, 1, 2])), 3);
  });

  test('a missed past day breaks it', () {
    expect(_streak(_habit(done: [0, 2, 3])), 1);
  });

  test('unscheduled days are skipped', () {
    // Weekdays only; today is Monday, so 1 and 2 days ago are off.
    expect(_streak(_habit(days: {1, 2, 3, 4, 5}, done: [3, 4])), 2);
  });

  test('a day off keeps the streak of a weekday habit', () {
    final friday = DateTime(2026, 12, 4);
    var habit = Habit(
      id: 'h',
      name: 'x',
      weekdays: const {1, 2, 3, 4, 5},
      createdAt: _today,
    );
    for (final offset in [0, 1, 3, 4]) {
      habit = habit.toggled(Dates.addDays(_today, offset));
    }
    habit = habit.skipToggled(DateTime(2026, 12, 2));

    expect(HabitInsights.currentStreak(habit, friday), 4);
  });

  test('best streak finds the longest run', () {
    final habit = _habit(done: [1, 2, 5, 6, 7, 8]);

    expect(HabitInsights.bestStreak(habit, _today), 4);
    expect(HabitInsights.bestStreak(_habit(days: {}), _today), 0);
  });

  test('completion rate excludes a pending today', () {
    final habit = _habit(done: [1, 2]);

    expect(
      HabitInsights.completionRate(habit, _today, days: 4),
      closeTo(2 / 3, 1e-9),
    );
  });

  test('completion rate starts when the habit was created', () {
    final habit = Habit(id: 'h', name: 'x', createdAt: _today);

    expect(HabitInsights.completionRate(habit, _today), 0);
    expect(HabitInsights.completionRate(habit.toggled(_today), _today), 1);
    expect(
      HabitInsights.completionRate(
        _habit(days: {DateTime.sunday}, done: [1]),
        _today,
        days: 3,
      ),
      1,
    );
  });
}
