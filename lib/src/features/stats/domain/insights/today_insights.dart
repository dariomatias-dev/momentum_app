import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// How much of a day is done.
class Progress {
  /// [done] of [total] items; [score] defaults to [done].
  const new(this.done, this.total, [double? score])
    : score = score ?? done * 1.0;

  /// Items completed.
  final int done;

  /// Items expected.
  final int total;

  /// [done] plus partial credit from checklists and counters.
  final double score;

  /// [score] as a share of [total], from 0 to 1.
  double get ratio => total == 0 ? 0 : (score / total).clamp(0, 1);

  /// Whether there was something to do and all of it is done.
  bool get isComplete => total > 0 && done >= total;
}

/// What a day holds.
abstract final class TodayInsights {
  /// Open tasks due on [today] or earlier, and the ones finished on it.
  static List<Task> tasksForToday(List<Task> tasks, DateTime today) {
    final day = Dates.dayOf(today);
    bool belongs(Task task) {
      final completedAt = task.completedAt;
      if (completedAt != null) return Dates.sameDay(completedAt, day);
      final due = task.due;
      return due != null && !due.isAfter(day);
    }

    return tasks.where(belongs).toList();
  }

  /// Open tasks due on [today] or earlier, which can move to tomorrow.
  static List<Task> openUntilToday(List<Task> tasks, DateTime today) =>
      tasksForToday(tasks, today).where((task) => !task.isDone).toList();

  /// Progress over the tasks of [today] and the habits due on it.
  static Progress todayProgress(
    List<Task> tasks,
    List<Habit> habits,
    DateTime today,
  ) {
    final todays = tasksForToday(tasks, today);
    final due = habits.where((habit) => habit.isDueOn(today)).toList();
    return Progress(
      todays.where((task) => task.isDone).length +
          due.where((habit) => habit.isDoneOn(today)).length,
      todays.length + due.length,
      todays.fold<double>(0, (sum, task) => sum + task.completion) +
          due.fold<double>(0, (sum, habit) => sum + habit.ratioOn(today)),
    );
  }
}
