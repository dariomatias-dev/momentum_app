import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/rules/recurrence_rules.dart';
import 'package:momentum/src/features/today/domain/today_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tasks_view_model.g.dart';

/// The tasks, newest first.
///
/// An intent changes the list at once and writes it behind, so the interface
/// never waits for the database.
@Riverpod(keepAlive: true)
class TasksViewModel extends _$TasksViewModel {
  Future<void> _pending = Future.value();

  @override
  List<Task> build() => const [];

  /// Reads the stored tasks.
  Future<void> load() async {
    final stored = await ref.read(taskRepositoryProvider).loadAll();
    state = List.unmodifiable(stored.reversed);
  }

  /// Completes when everything changed so far has been written.
  @visibleForTesting
  Future<void> flush() => _pending;

  /// The task with [id], if there is one.
  Task? byId(String id) {
    for (final task in state) {
      if (task.id == id) return task;
    }
    return null;
  }

  /// Puts [task] first.
  void add(Task task) => _commit([task, ...state]);

  /// Saves the changes made to [task].
  void update(Task task) => _commit([
    for (final other in state)
      if (other.id == task.id) task else other,
  ]);

  /// Completes or reopens a task. Completing a recurring one creates its next
  /// occurrence; reopening it removes that occurrence while still open.
  void toggle(String id) {
    final task = byId(id);
    if (task == null) return;
    final completedAt = task.completedAt;
    if (completedAt != null) {
      _reopen(task, completedAt);
      return;
    }
    final now = ref.read(clockProvider)();
    final next = task.nextOccurrence(
      ref.read(idGeneratorProvider).newId(),
      now,
    );
    final done = task.copyWith(
      completedAt: now,
      seriesId: task.recurrence == null
          ? task.seriesId
          : task.seriesId ?? task.id,
    );
    _commit([
      ?next,
      for (final other in state)
        if (other.id == id) done else other,
    ]);
  }

  void _reopen(Task task, DateTime completedAt) {
    final due = task.nextOccurrence('', completedAt)?.due;
    final series = task.seriesId ?? task.id;
    bool isItsNext(Task other) =>
        due != null &&
        !other.isDone &&
        other.seriesId == series &&
        other.due != null &&
        Dates.sameDay(other.due!, due);

    _commit([
      for (final other in state)
        if (other.id == task.id)
          task.copyWith(completedAt: null)
        else if (!isItsNext(other))
          other,
    ]);
  }

  /// Checks or unchecks an item of the checklist.
  void toggleSubtask(String taskId, String subtaskId) {
    final task = byId(taskId);
    if (task == null) return;
    update(
      task.copyWith(
        subtasks: [
          for (final item in task.subtasks)
            if (item.id == subtaskId) item.copyWith(done: !item.done) else item,
        ],
      ),
    );
  }

  /// Places the tasks of a day in the order of [orderedIds].
  void reorder(List<String> orderedIds) =>
      _commit(TodayPlan.reorder(state, orderedIds));

  /// Moves the tasks with [ids] to tomorrow and returns how to undo it.
  void Function() moveToTomorrow(Set<String> ids) {
    final before = {
      for (final task in state)
        if (ids.contains(task.id)) task.id: task,
    };
    final tomorrow = Dates.addDays(ref.read(clockProvider)(), 1);
    _commit(TodayPlan.reschedule(state, ids, tomorrow));
    return () => _commit([for (final task in state) before[task.id] ?? task]);
  }

  /// Removes a task and returns how to undo it.
  void Function() remove(String id) {
    final index = state.indexWhere((task) => task.id == id);
    if (index < 0) return () {};
    final removed = state[index];
    _commit([...state]..removeAt(index));
    return () => restore(removed, at: index);
  }

  /// Puts a removed [task] back at the position [at].
  void restore(Task task, {required int at}) {
    if (byId(task.id) != null) return;
    final next = [...state]..insert(at.clamp(0, state.length), task);
    // The database orders by insertion: putting one back in the middle takes
    // writing the list again.
    replaceAll(next);
  }

  /// Leaves only [tasks].
  void replaceAll(List<Task> tasks) {
    state = List.unmodifiable(tasks);
    final stored = state.reversed.toList();
    _write(() => ref.read(taskRepositoryProvider).replaceAll(stored));
  }

  void _commit(List<Task> next) {
    final before = {for (final task in state) task.id: task};
    state = List.unmodifiable(next);
    // Oldest first, so new tasks are inserted in the order they were made.
    final changed = [
      for (final task in next.reversed)
        if (before[task.id] != task) task,
    ];
    final removed = before.keys.toSet()
      ..removeAll([for (final task in next) task.id]);
    final repository = ref.read(taskRepositoryProvider);
    _write(() async {
      if (removed.isNotEmpty) await repository.deleteByIds(removed);
      if (changed.isNotEmpty) await repository.upsertAll(changed);
    });
  }

  // One write at a time, in the order of the intents; a failure is reported
  // and doesn't stop the ones after it.
  void _write(Future<void> Function() write) {
    final reporter = ref.read(errorReporterProvider);
    _pending = _pending.then((_) async {
      try {
        await write();
      } on Object catch (error, stackTrace) {
        reporter.report(error, stackTrace, context: 'Saving tasks');
      }
    });
  }
}
