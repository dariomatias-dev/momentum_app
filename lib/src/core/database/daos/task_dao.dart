import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/tables/subtasks_table.dart';
import 'package:momentum/src/core/database/tables/tasks_table.dart';

part 'task_dao.g.dart';

/// A task row with its checklist, in order.
typedef TaskRecord = ({TaskRow task, List<SubtaskRow> subtasks});

/// Reads and writes tasks.
@DriftAccessor(tables: [TasksTable, SubtasksTable])
class TaskDao extends DatabaseAccessor<AppDatabase> with _$TaskDaoMixin {
  /// Accesses the tasks of [attachedDatabase].
  new(super.attachedDatabase);

  /// Every task, in the order they were first written.
  Future<List<TaskRecord>> loadAll() => transaction(() async {
    final tasks = await (select(
      tasksTable,
    )..orderBy([(_) => OrderingTerm.asc(tasksTable.rowId)])).get();
    final items = await (select(
      subtasksTable,
    )..orderBy([(table) => OrderingTerm.asc(table.sortIndex)])).get();
    final checklists = <String, List<SubtaskRow>>{};
    for (final item in items) {
      checklists.putIfAbsent(item.taskId, () => []).add(item);
    }
    return [
      for (final task in tasks)
        (task: task, subtasks: checklists[task.id] ?? const []),
    ];
  });

  /// Adds [records], replacing the tasks with the same ids and their
  /// checklists.
  Future<void> upsertAll(List<TaskRecord> records) => transaction(() async {
    final ids = [for (final record in records) record.task.id];
    await (delete(
      subtasksTable,
    )..where((table) => table.taskId.isIn(ids))).go();
    await batch((batch) {
      batch
        ..insertAllOnConflictUpdate(tasksTable, [
          // As a data class, a null would be left out of the update and
          // the old value would stay.
          for (final record in records) record.task.toCompanion(false),
        ])
        ..insertAll(subtasksTable, [
          for (final record in records) ...record.subtasks,
        ]);
    });
  });

  /// Removes the tasks with [ids]; their checklists go with them.
  Future<void> deleteByIds(Set<String> ids) =>
      (delete(tasksTable)..where((table) => table.id.isIn(ids))).go();

  /// Leaves only [records].
  Future<void> replaceAll(List<TaskRecord> records) => transaction(() async {
    await clear();
    await upsertAll(records);
  });

  /// Removes every task.
  Future<void> clear() => delete(tasksTable).go();
}
