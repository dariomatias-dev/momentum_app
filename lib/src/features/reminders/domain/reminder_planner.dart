import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/reminders/domain/reminder.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Decides which notifications should exist for the current data.
abstract final class ReminderPlanner {
  /// Time of the reminder of a task without one: 09:00.
  static const int defaultTaskMinutes = 9 * 60;

  /// Time of the Sunday summary: 19:00.
  static const int summaryMinutes = 19 * 60;

  /// Most task reminders kept, since systems limit pending notifications.
  static const maxTaskReminders = 40;

  /// Habits with a time, then the nearest future tasks, then the summary.
  static List<Reminder> plan(
    List<Task> tasks,
    List<Habit> habits,
    AppSettings settings,
    DateTime now,
  ) {
    if (!settings.notifications) return const [];
    return [
      for (final habit in habits)
        if (habit.reminder case final minutes?)
          for (final weekday in habit.weekdays)
            Reminder.habit(habit: habit, weekday: weekday, minutes: minutes),
      ..._taskReminders(tasks, now),
      if (settings.weeklySummary)
        const Reminder.summary(
          weekday: DateTime.sunday,
          minutes: summaryMinutes,
        ),
    ];
  }

  static Iterable<Reminder> _taskReminders(List<Task> tasks, DateTime now) {
    final upcoming = <({DateTime at, Task task})>[];
    for (final task in tasks) {
      final due = task.due;
      if (task.isDone || !task.remind || due == null) continue;
      final minutes = task.time ?? defaultTaskMinutes;
      // The wall clock time, whatever daylight saving does that day.
      final at = DateTime(due.year, due.month, due.day, 0, minutes);
      if (at.isAfter(now)) upcoming.add((at: at, task: task));
    }
    upcoming.sort((a, b) => a.at.compareTo(b.at));
    return [
      for (final (:at, :task) in upcoming.take(maxTaskReminders))
        Reminder.task(task: task, at: at),
    ];
  }
}
