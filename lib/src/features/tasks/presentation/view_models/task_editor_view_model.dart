import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_draft.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_editor_view_model.g.dart';

/// The draft behind the task editor: of [original], or of a new task.
@riverpod
class TaskEditorViewModel extends _$TaskEditorViewModel {
  @override
  TaskDraft build(Task? original) => original == null
      // A new task starts due today.
      ? TaskDraft(due: _today)
      : TaskDraft.of(original);

  DateTime get _today => Dates.dayOf(ref.read(clockProvider)());

  /// Changes the title.
  void setTitle(String title) => state = state.copyWith(title: title);

  /// Changes the notes.
  void setNotes(String notes) => state = state.copyWith(notes: notes);

  /// Changes the urgency.
  void setPriority(Priority priority) =>
      state = state.copyWith(priority: priority);

  /// Changes the category.
  void setCategory(TaskCategory category) =>
      state = state.copyWith(category: category);

  /// Changes the due day, or removes it.
  void setDue(DateTime? day) =>
      state = state.withDue(day == null ? null : Dates.dayOf(day));

  /// Changes the time, or makes it an all day task.
  void setTime(int? minutes) => state = state.copyWith(time: minutes);

  /// Changes how it repeats; a repeating task needs a day, today without one.
  void setRecurrence(Recurrence? recurrence) => state = state.copyWith(
    recurrence: recurrence,
    due: recurrence == null ? state.due : state.due ?? _today,
  );

  /// Turns the reminder on or off. Returns false when it can't be turned on
  /// for lack of a day.
  bool setRemind({required bool on}) {
    if (on && state.due == null) return false;
    state = state.copyWith(remind: on);
    return true;
  }

  /// Adds a checklist item; a blank one is ignored.
  void addItem(String title) {
    final text = title.trim();
    if (text.isEmpty) return;
    state = state.copyWith(
      subtasks: [
        ...state.subtasks,
        Subtask(id: ref.read(idGeneratorProvider).newId(), title: text),
      ],
    );
  }

  /// Removes the checklist item with [id].
  void removeItem(String id) => state = state.copyWith(
    subtasks: [
      for (final item in state.subtasks)
        if (item.id != id) item,
    ],
  );

  /// Checks or unchecks the item with [id].
  void toggleItem(String id) => state = state.copyWith(
    subtasks: [
      for (final item in state.subtasks)
        if (item.id == id) item.copyWith(done: !item.done) else item,
    ],
  );

  /// Stores the draft. Returns false, storing nothing, without a title.
  bool save() {
    final draft = state;
    if (!draft.canSave) return false;
    final tasks = ref.read(tasksViewModelProvider.notifier);
    final original = this.original;
    final title = draft.title.trim();
    final notes = draft.notes.trim();
    if (original == null) {
      tasks.add(
        Task(
          id: ref.read(idGeneratorProvider).newId(),
          title: title,
          notes: notes,
          priority: draft.priority,
          category: draft.category,
          due: draft.due,
          time: draft.time,
          recurrence: draft.recurrence,
          subtasks: draft.subtasks,
          remind: draft.remind,
          createdAt: ref.read(clockProvider)(),
        ),
      );
    } else {
      // What the editor doesn't show, as when it was completed, stays.
      tasks.update(
        (tasks.byId(original.id) ?? original).copyWith(
          title: title,
          notes: notes,
          priority: draft.priority,
          category: draft.category,
          due: draft.due,
          time: draft.time,
          recurrence: draft.recurrence,
          subtasks: draft.subtasks,
          remind: draft.remind,
        ),
      );
    }
    return true;
  }

  /// Removes the edited task and returns how to undo it.
  void Function() delete() {
    final original = this.original;
    if (original == null) return () {};
    return ref.read(tasksViewModelProvider.notifier).remove(original.id);
  }
}
