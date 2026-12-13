import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/daos/task_dao.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/core/utils/weekday_mask.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// Converts tasks to their rows and back.
abstract final class TaskMapper {
  /// The rows of [task].
  static TaskRecord toRecord(Task task) {
    final due = task.due;
    final (kind, weekdays, monthDay) = switch (task.recurrence) {
      null => (null, null, null),
      DailyRecurrence() => ('daily', null, null),
      WeeklyRecurrence(weekdays: final days) => (
        'weekly',
        WeekdayMask.encode(days),
        null,
      ),
      MonthlyRecurrence(monthDay: final day) => ('monthly', null, day),
    };
    return (
      task: TaskRow(
        id: task.id,
        title: task.title,
        notes: task.notes,
        priority: task.priority.name,
        category: task.category.name,
        due: due == null ? null : Dates.key(due),
        time: task.time,
        recurrenceKind: kind,
        recurrenceWeekdays: weekdays,
        recurrenceMonthDay: monthDay,
        seriesId: task.seriesId,
        remind: task.remind,
        position: task.position,
        createdAt: task.createdAt.microsecondsSinceEpoch,
        completedAt: task.completedAt?.microsecondsSinceEpoch,
      ),
      subtasks: [
        for (final (index, item) in task.subtasks.indexed)
          SubtaskRow(
            taskId: task.id,
            id: item.id,
            title: item.title,
            done: item.done,
            sortIndex: index,
          ),
      ],
    );
  }

  /// The task in [record]; unknown names fall back to the defaults.
  static Task toEntity(TaskRecord record) {
    final row = record.task;
    final due = row.due;
    final completedAt = row.completedAt;
    return Task(
      id: row.id,
      title: row.title,
      notes: row.notes,
      priority: Priority.values.asNameMap()[row.priority] ?? Priority.medium,
      category:
          TaskCategory.values.asNameMap()[row.category] ??
          TaskCategory.personal,
      due: due == null ? null : Dates.parseKey(due),
      time: row.time,
      recurrence: switch (row.recurrenceKind) {
        'daily' => const Recurrence.daily(),
        'weekly' => Recurrence.weekly(
          WeekdayMask.decode(row.recurrenceWeekdays ?? 0),
        ),
        'monthly' => Recurrence.monthly(row.recurrenceMonthDay ?? 1),
        _ => null,
      },
      seriesId: row.seriesId,
      subtasks: [
        for (final item in record.subtasks)
          Subtask(id: item.id, title: item.title, done: item.done),
      ],
      remind: row.remind,
      position: row.position,
      createdAt: DateTime.fromMicrosecondsSinceEpoch(row.createdAt),
      completedAt: completedAt == null
          ? null
          : DateTime.fromMicrosecondsSinceEpoch(completedAt),
    );
  }
}
