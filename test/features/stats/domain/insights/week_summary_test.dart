import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _today = DateTime(2026, 11, 30); // A Monday.
DateTime _ago(int days) => Dates.addDays(_today, -days);

void main() {
  test('gathers the week', () {
    var habit = Habit(id: 'h', name: 'x', createdAt: _ago(10));
    for (var day = 0; day < 7; day++) {
      habit = habit.toggled(_ago(day));
    }
    final task = Task(
      id: 'a',
      title: 'a',
      createdAt: _ago(5),
      completedAt: _ago(2),
    );

    final summary = WeekSummary.of([task], [habit], _today);

    expect(summary.tasksDone, 1);
    expect(summary.habitChecks, 7);
    expect(summary.bestDay, _ago(2));
    expect(summary.strongestHabit, habit);
    expect(summary.strongestRate, 1);
    expect(summary.score, greaterThan(0));
    expect(summary.isEmpty, isFalse);
  });

  test('an empty week has no best day or habit', () {
    final summary = WeekSummary.of([], [], _today);

    expect(summary.isEmpty, isTrue);
    expect(summary.bestDay, isNull);
    expect(summary.strongestHabit, isNull);
    expect((summary.score, summary.delta), (0, null));
  });
}
