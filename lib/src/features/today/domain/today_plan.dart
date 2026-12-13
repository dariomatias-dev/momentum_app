import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// The order of the day and what Today offers around it.
abstract final class TodayPlan {
  /// Hour from which moving the open tasks to tomorrow is offered.
  static const planHour = 18;

  /// Open tasks of [today]. The order chosen by hand comes first; the rest
  /// goes overdue first, then by time and priority.
  static List<Task> open(List<Task> tasks, DateTime today) =>
      TodayInsights.openUntilToday(tasks, today)
        ..sort((a, b) => _compare(a, b, today));

  /// Tasks finished on [today].
  static List<Task> done(List<Task> tasks, DateTime today) =>
      TodayInsights.tasksForToday(
        tasks,
        today,
      ).where((task) => task.isDone).toList();

  static int _compare(Task a, Task b, DateTime today) {
    final byPosition = _nullsLast(a.position, b.position);
    if (a.position != null || b.position != null) return byPosition;
    final overdue = (b.isOverdue(today) ? 1 : 0) - (a.isOverdue(today) ? 1 : 0);
    if (overdue != 0) return overdue;
    if (a.time != b.time) return _nullsLast(a.time, b.time);
    return b.priority.index.compareTo(a.priority.index);
  }

  static int _nullsLast(num? a, num? b) {
    if (a == null) return b == null ? 0 : 1;
    return b == null ? -1 : a.compareTo(b);
  }

  /// [tasks] with the ones in [orderedIds] placed in that order.
  static List<Task> reorder(List<Task> tasks, List<String> orderedIds) {
    final positions = {
      for (final (index, id) in orderedIds.indexed) id: index.toDouble(),
    };
    return [
      for (final task in tasks)
        if (positions[task.id] case final position?)
          task.copyWith(position: position)
        else
          task,
    ];
  }

  /// [tasks] with the ones in [ids] due on [day], out of the manual order.
  static List<Task> reschedule(
    List<Task> tasks,
    Set<String> ids,
    DateTime day,
  ) => [
    for (final task in tasks)
      if (ids.contains(task.id))
        task.copyWith(due: Dates.dayOf(day), position: null)
      else
        task,
  ];

  /// Open tasks to offer moving to tomorrow: only in the evening, until
  /// dismissed for the day.
  static List<Task> planCandidates(
    List<Task> tasks,
    AppSettings settings,
    DateTime now,
  ) {
    if (now.hour < planHour || settings.dismissedPlan == Dates.key(now)) {
      return const [];
    }
    return open(tasks, now);
  }

  /// Identifies the week a recap shown on [today] is about.
  static String summaryKey(DateTime today) =>
      Dates.key(Dates.startOfWeek(Dates.addDays(today, -1)));

  /// Whether the week recap shows: Sundays and Mondays, until dismissed.
  static bool showsSummary(AppSettings settings, DateTime today) =>
      (today.weekday == DateTime.sunday || today.weekday == DateTime.monday) &&
      settings.dismissedSummary != summaryKey(today);
}
