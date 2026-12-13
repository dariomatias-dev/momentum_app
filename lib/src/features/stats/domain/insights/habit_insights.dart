import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

/// Streaks and adherence of a habit.
///
/// Days off and unscheduled days are ignored, and an unfinished today never
/// counts against the habit, since the day isn't over.
abstract final class HabitInsights {
  // Furthest a current streak is searched back.
  static const _streakLimit = 800;

  /// Whether [habit] had been created by [day].
  static bool existedOn(Habit habit, DateTime day) =>
      !Dates.dayOf(day).isBefore(Dates.dayOf(habit.createdAt));

  /// Consecutive due days completed up to [today].
  static int currentStreak(Habit habit, DateTime today) {
    var streak = 0;
    var day = Dates.dayOf(today);
    for (var i = 0; i < _streakLimit && existedOn(habit, day); i++) {
      if (habit.isDueOn(day)) {
        if (habit.isDoneOn(day)) {
          streak++;
        } else if (i > 0) {
          break;
        }
      }
      day = Dates.addDays(day, -1);
    }
    return streak;
  }

  /// Longest run of completed due days since [habit] was created.
  static int bestStreak(Habit habit, DateTime today) {
    var best = 0;
    var run = 0;
    final end = Dates.dayOf(today);
    for (
      var day = Dates.dayOf(habit.createdAt);
      !day.isAfter(end);
      day = Dates.addDays(day, 1)
    ) {
      if (!habit.isDueOn(day)) continue;
      if (habit.isDoneOn(day)) {
        run++;
        if (run > best) best = run;
      } else if (!Dates.sameDay(day, end)) {
        run = 0;
      }
    }
    return best;
  }

  /// Share of due days completed in the last [days], from 0 to 1.
  static double completionRate(Habit habit, DateTime today, {int days = 30}) {
    var due = 0;
    var done = 0;
    final end = Dates.dayOf(today);
    for (var i = 0; i < days; i++) {
      final day = Dates.addDays(end, -i);
      if (!existedOn(habit, day)) break;
      if (!habit.isDueOn(day)) continue;
      final isDone = habit.isDoneOn(day);
      if (i == 0 && !isDone) continue;
      due++;
      if (isDone) done++;
    }
    return due == 0 ? 0 : done / due;
  }
}
