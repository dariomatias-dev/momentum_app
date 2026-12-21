import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/activity_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// The last seven days at a glance.
class WeekSummary {
  /// A summary.
  const new({
    required this.score,
    required this.delta,
    required this.tasksDone,
    required this.habitChecks,
    required this.bestDay,
    required this.strongestHabit,
    required this.strongestRate,
  });

  /// The week ending on [today].
  factory of(List<Task> tasks, List<Habit> habits, DateTime today) {
    const days = DateTime.daysPerWeek;
    final momentum = MomentumScore.of(tasks, habits, today);
    final counts = ActivityInsights.activity(tasks, habits, today, days);

    final start = Dates.addDays(today, 1 - days);
    var most = 0;
    DateTime? bestDay;
    for (var i = 0; i < days; i++) {
      if (counts[i] > most) {
        most = counts[i];
        bestDay = Dates.addDays(start, i);
      }
    }

    Habit? strongest;
    var strongestRate = 0.0;
    for (final habit in habits) {
      final rate = HabitInsights.completionRate(habit, today, days: days);
      if (rate > strongestRate) {
        strongestRate = rate;
        strongest = habit;
      }
    }

    int sum(List<int> values) => values.fold(0, (a, b) => a + b);
    final tasksDone = sum(ActivityInsights.completedPerDay(tasks, today, days));
    return WeekSummary(
      score: momentum.score,
      delta: momentum.delta,
      tasksDone: tasksDone,
      habitChecks: sum(counts) - tasksDone,
      bestDay: bestDay,
      strongestHabit: strongest,
      strongestRate: strongestRate,
    );
  }

  /// Momentum score of the week.
  final int score;

  /// Change from the week before, or null when there is nothing to compare.
  final int? delta;

  /// Tasks completed.
  final int tasksDone;

  /// Habit completions.
  final int habitChecks;

  /// Day with the most activity, or null when the week was empty.
  final DateTime? bestDay;

  /// Habit with the highest completion rate.
  final Habit? strongestHabit;

  /// Completion rate of [strongestHabit].
  final double strongestRate;

  /// Whether nothing was done.
  bool get isEmpty => tasksDone == 0 && habitChecks == 0;
}
