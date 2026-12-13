import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// What was done over time. Lists of days go from oldest to newest and end
/// on today.
abstract final class ActivityInsights {
  /// Tasks completed on each of the last [days].
  static List<int> completedPerDay(List<Task> tasks, DateTime today, int days) {
    final start = Dates.addDays(today, 1 - days);
    final counts = List<int>.filled(days, 0);
    for (final task in tasks) {
      final completedAt = task.completedAt;
      if (completedAt == null) continue;
      final index = Dates.daysBetween(start, completedAt);
      if (index >= 0 && index < days) counts[index]++;
    }
    return counts;
  }

  /// Tasks and habits completed on each of the last [days].
  static List<int> activity(
    List<Task> tasks,
    List<Habit> habits,
    DateTime today,
    int days,
  ) {
    final counts = completedPerDay(tasks, today, days);
    final start = Dates.addDays(today, 1 - days);
    for (final habit in habits) {
      for (final key in habit.completions) {
        final index = Dates.daysBetween(start, Dates.parseKey(key));
        if (index >= 0 && index < days) counts[index]++;
      }
    }
    return counts;
  }

  /// Tasks ever completed.
  static int tasksCompleted(List<Task> tasks) =>
      tasks.where((task) => task.isDone).length;

  /// Tasks completed in the last [days], by category.
  static Map<TaskCategory, int> categoryBreakdown(
    List<Task> tasks,
    DateTime today, {
    int days = 30,
  }) {
    final from = Dates.addDays(today, 1 - days);
    final counts = {for (final category in TaskCategory.values) category: 0};
    for (final task in tasks) {
      final completedAt = task.completedAt;
      if (completedAt != null && !completedAt.isBefore(from)) {
        counts[task.category] = counts[task.category]! + 1;
      }
    }
    return counts;
  }

  /// Days on which at least one habit was due and all due ones were done.
  static int perfectDays(List<Habit> habits, DateTime today, {int days = 400}) {
    final end = Dates.dayOf(today);
    var count = 0;
    for (var i = 0; i < days; i++) {
      final day = Dates.addDays(end, -i);
      final due = habits.where(
        (habit) => HabitInsights.existedOn(habit, day) && habit.isDueOn(day),
      );
      if (due.isNotEmpty && due.every((habit) => habit.isDoneOn(day))) count++;
    }
    return count;
  }

  /// Weekday with the most activity in the last [days], or null without any.
  static int? bestWeekday(
    List<Task> tasks,
    List<Habit> habits,
    DateTime today, {
    int days = 56,
  }) {
    final counts = activity(tasks, habits, today, days);
    final start = Dates.addDays(today, 1 - days);
    final byWeekday = <int, int>{};
    for (var i = 0; i < days; i++) {
      final weekday = Dates.addDays(start, i).weekday;
      byWeekday[weekday] = (byWeekday[weekday] ?? 0) + counts[i];
    }
    int? best;
    var most = 0;
    for (var weekday = 1; weekday <= DateTime.daysPerWeek; weekday++) {
      final count = byWeekday[weekday] ?? 0;
      if (count > most) {
        most = count;
        best = weekday;
      }
    }
    return best;
  }
}
