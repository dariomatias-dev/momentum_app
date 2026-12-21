import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// A 0 to 100 blend of habit adherence, task throughput and consistency,
/// over the last week and the one before.
class MomentumScore {
  /// The score of this week and of the [previous] one.
  const new(this.score, [this.previous]);

  /// The score of the seven days ending on [today].
  factory of(List<Task> tasks, List<Habit> habits, DateTime today) {
    final end = Dates.dayOf(today);
    return MomentumScore(
      _weekScore(tasks, habits, end, ongoing: true) ?? 0,
      _weekScore(
        tasks,
        habits,
        Dates.addDays(end, -DateTime.daysPerWeek),
        ongoing: false,
      ),
    );
  }

  /// Score of this week.
  final int score;

  /// Score of the week before, or null when it had nothing to measure, as in
  /// the first week of use.
  final int? previous;

  /// Change from the week before, or null when there is nothing to compare.
  int? get delta => switch (previous) {
    final previous? => score - previous,
    null => null,
  };

  /// Share of the score that habits done weigh.
  static const habitWeight = 0.4;

  /// Share of the score that tasks finished on time weigh.
  static const taskWeight = 0.35;

  /// Share of the score that days with some activity weigh.
  static const consistencyWeight = 0.25;

  // Parts without data are left out and the rest reweighted; a week without
  // any has no score. While [end] is [ongoing], what it still has to do is
  // not held against it.
  static int? _weekScore(
    List<Task> tasks,
    List<Habit> habits,
    DateTime end, {
    required bool ongoing,
  }) {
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
        if (ongoing && Dates.sameDay(day, end) && !done) continue;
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
          (!ongoing || dueDay.isBefore(end)) &&
          (completedAt == null || completedAt.isAfter(Dates.addDays(end, 1)))) {
        missed++;
      }
    }

    if (due == 0 && finished + missed == 0 && activeDays.isEmpty) return null;
    final days = ongoing && !activeDays.contains(Dates.key(end))
        ? DateTime.daysPerWeek - 1
        : DateTime.daysPerWeek;
    final parts = [
      if (due > 0) (value: habitsDone / due, weight: habitWeight),
      if (finished + missed > 0)
        (value: finished / (finished + missed), weight: taskWeight),
      (value: activeDays.length / days, weight: consistencyWeight),
    ];
    final weight = parts.fold<double>(0, (sum, part) => sum + part.weight);
    final total = parts.fold<double>(
      0,
      (sum, part) => sum + part.value * part.weight,
    );
    return (total / weight * 100).round().clamp(0, 100);
  }
}
