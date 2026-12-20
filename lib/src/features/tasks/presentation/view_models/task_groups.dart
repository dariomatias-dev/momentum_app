import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_groups.g.dart';

/// Where an open task falls, by its due day.
enum TaskDueGroup {
  /// Past its day.
  overdue,

  /// Due today.
  today,

  /// Due tomorrow.
  tomorrow,

  /// Due within the week.
  nextDays,

  /// Due further ahead.
  later,

  /// Without a date.
  noDate,
}

/// Tasks under one heading: a due group for open ones, the day they were
/// finished for the others.
@immutable
class TaskSection {
  /// The tasks of an open group.
  const new due(TaskDueGroup this.group, this.tasks) : completedOn = null;

  /// The tasks finished on a day.
  const new completed(DateTime this.completedOn, this.tasks) : group = null;

  /// The due group, for open tasks.
  final TaskDueGroup? group;

  /// The day of completion, for finished ones.
  final DateTime? completedOn;

  /// The tasks, in order.
  final List<Task> tasks;
}

/// How many finished tasks the list reaches back to.
const doneListLimit = 150;

/// [tasks] as the screen lists them under [filter] on [today].
List<TaskSection> groupTasks(
  List<Task> tasks,
  TasksFilter filter,
  DateTime today,
) {
  final matching = tasks.where(filter.matches);
  if (filter.status == TaskStatusFilter.done) return _finished(matching);

  final groups = {for (final group in TaskDueGroup.values) group: <Task>[]};
  for (final task in matching.where((task) => !task.isDone)) {
    groups[_groupOf(task, today)]!.add(task);
  }
  return [
    for (final group in _shown(filter.status))
      if (groups[group]!.isNotEmpty)
        TaskSection.due(group, groups[group]!..sort(_orderOf(group))),
  ];
}

List<TaskSection> _finished(Iterable<Task> tasks) {
  final done = tasks.where((task) => task.isDone).toList()
    ..sort((a, b) => b.completedAt!.compareTo(a.completedAt!));
  final days = <DateTime, List<Task>>{};
  for (final task in done.take(doneListLimit)) {
    days.putIfAbsent(Dates.dayOf(task.completedAt!), () => []).add(task);
  }
  return [
    for (final MapEntry(:key, :value) in days.entries)
      TaskSection.completed(key, value),
  ];
}

TaskDueGroup _groupOf(Task task, DateTime today) {
  final due = task.due;
  if (due == null) return TaskDueGroup.noDate;
  final away = Dates.daysBetween(today, due);
  if (away < 0) return TaskDueGroup.overdue;
  if (away == 0) return TaskDueGroup.today;
  if (away == 1) return TaskDueGroup.tomorrow;
  return away < DateTime.daysPerWeek
      ? TaskDueGroup.nextDays
      : TaskDueGroup.later;
}

List<TaskDueGroup> _shown(TaskStatusFilter status) => switch (status) {
  TaskStatusFilter.open => TaskDueGroup.values,
  TaskStatusFilter.today => [TaskDueGroup.overdue, TaskDueGroup.today],
  TaskStatusFilter.upcoming => [
    TaskDueGroup.tomorrow,
    TaskDueGroup.nextDays,
    TaskDueGroup.later,
  ],
  TaskStatusFilter.noDate => [TaskDueGroup.noDate],
  TaskStatusFilter.done => const [],
};

// The most urgent first, then the oldest.
int _byPriority(Task a, Task b) {
  final priority = b.priority.index.compareTo(a.priority.index);
  return priority != 0 ? priority : a.createdAt.compareTo(b.createdAt);
}

// Groups spanning several days go by day first.
int _byDue(Task a, Task b) {
  final due = a.due!.compareTo(b.due!);
  return due != 0 ? due : _byPriority(a, b);
}

int Function(Task, Task) _orderOf(TaskDueGroup group) => switch (group) {
  TaskDueGroup.overdue || TaskDueGroup.nextDays || TaskDueGroup.later => _byDue,
  TaskDueGroup.today ||
  TaskDueGroup.tomorrow ||
  TaskDueGroup.noDate => _byPriority,
};

/// The sections of the tasks screen.
@riverpod
List<TaskSection> taskSections(Ref ref) => groupTasks(
  ref.watch(tasksViewModelProvider),
  ref.watch(tasksFilteringProvider),
  ref.watch(currentDayProvider),
);
