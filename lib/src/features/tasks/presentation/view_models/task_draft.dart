import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

part 'task_draft.freezed.dart';

/// A task as it is being written.
@freezed
abstract class TaskDraft with _$TaskDraft {
  /// An empty draft.
  const factory({
    @Default('') String title,
    @Default('') String notes,
    @Default(Priority.medium) Priority priority,
    @Default(TaskCategory.personal) TaskCategory category,
    DateTime? due,
    int? time,
    Recurrence? recurrence,
    @Default(false) bool remind,
    @Default(<Subtask>[]) List<Subtask> subtasks,
  }) = _TaskDraft;

  const new _();

  /// The draft of a [task] being edited.
  factory of(Task task) => TaskDraft(
    title: task.title,
    notes: task.notes,
    priority: task.priority,
    category: task.category,
    due: task.due,
    time: task.time,
    recurrence: task.recurrence,
    remind: task.remind,
    subtasks: task.subtasks,
  );

  /// Whether it can be saved: it needs a title.
  bool get canSave => title.trim().isNotEmpty;

  /// The draft due on [day]. Without a day there is no time, repetition or
  /// reminder either.
  TaskDraft withDue(DateTime? day) => day == null
      ? copyWith(due: null, time: null, recurrence: null, remind: false)
      : copyWith(due: day);

  /// Whether closing now would lose something typed or changed since
  /// [original], null for a new task.
  bool differsFrom(Task? original) {
    if (original == null) {
      return title.trim().isNotEmpty ||
          notes.trim().isNotEmpty ||
          subtasks.isNotEmpty;
    }
    List<(String, bool)> items(List<Subtask> list) => [
      for (final item in list) (item.title, item.done),
    ];
    return title.trim() != original.title ||
        notes.trim() != original.notes ||
        priority != original.priority ||
        category != original.category ||
        due != original.due ||
        time != original.time ||
        recurrence != original.recurrence ||
        remind != original.remind ||
        !listEquals(items(subtasks), items(original.subtasks));
  }
}
