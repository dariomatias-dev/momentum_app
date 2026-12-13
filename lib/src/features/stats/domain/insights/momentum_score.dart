import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// A 0 to 100 blend of habit adherence, task throughput and consistency,
/// over the last week and the one before.
class MomentumScore {
  /// The score of this week and of the [previous] one.
  const new(this.score, this.previous);

  /// The score of the seven days ending on [today].
  factory of(List<Task> tasks, List<Habit> habits, DateTime today) {
    final end = Dates.dayOf(today);
    return MomentumScore(
      _weekScore(tasks, habits, end),
      _weekScore(tasks, habits, Dates.addDays(end, -DateTime.daysPerWeek)),
    );
  }

  /// Score of this week.
  final int score;

  /// Score of the week before.
  final int previous;

  /// Change from the week before.
  int get delta => score - previous;

  static const _habitWeight = 0.4;
  static const _taskWeight = 0.35;
  static const _consistencyWeight = 0.25;

  // Parts without data are left out and the rest reweighted.
  static int _weekScore(List<Task> tasks, List<Habit> habits, DateTime end) {
    final start = Dates.addDays(end, 1 - DateTime.daysPerWeek);
    bool inWeek(DateTime date) {
      final day = Dates.dayOf(date);
      return !day.isBefore(start) && !day.isAfter(end);
    }

    var due = 0;
    var habitsDone = 0;
    final activeDays = <String>{};
    for (final habit in habits) {
      for (var day = start; !day.isAfter(end); day = Dates.addDays(day, 1)) {
        if (!HabitInsights.existedOn(habit, day) || !habit.isDueOn(day)) {
          continue;
        }
        final done = habit.isDoneOn(day);
        if (Dates.sameDay(day, end) && !done) continue;
        due++;
        if (done) {
          habitsDone++;
          activeDays.add(Dates.key(day));
        }
      }
    }

    var finished = 0;
    var missed = 0;
    for (final task in tasks) {
      final completedAt = task.completedAt;
      final dueDay = task.due;
      if (completedAt != null && inWeek(completedAt)) {
        finished++;
        activeDays.add(Dates.key(completedAt));
      } else if (dueDay != null &&
          inWeek(dueDay) &&
          dueDay.isBefore(end) &&
          (completedAt == null || completedAt.isAfter(Dates.addDays(end, 1)))) {
        missed++;
      }
    }

    final parts = [
      if (due > 0) (value: habitsDone / due, weight: _habitWeight),
      if (finished + missed > 0)
        (value: finished / (finished + missed), weight: _taskWeight),
      (
        value: activeDays.length / DateTime.daysPerWeek,
        weight: _consistencyWeight,
      ),
    ];
    final weight = parts.fold<double>(0, (sum, part) => sum + part.weight);
    final total = parts.fold<double>(
      0,
      (sum, part) => sum + part.value * part.weight,
    );
    return (total / weight * 100).round().clamp(0, 100);
  }
}
