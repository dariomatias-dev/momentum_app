import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/tables/tasks_table.dart';

/// Checklist items. The next occurrence of a task copies them with their
/// ids, so an id is only unique within its task.
@DataClassName('SubtaskRow')
class SubtasksTable extends Table {
  @override
  String get tableName => 'subtasks';

  /// The task it belongs to.
  TextColumn get taskId =>
      text().references(TasksTable, #id, onDelete: KeyAction.cascade)();

  /// Item id.
  TextColumn get id => text()();

  /// Title.
  TextColumn get title => text()();

  /// Whether it is done.
  BoolColumn get done => boolean()();

  /// Place in the checklist.
  IntColumn get sortIndex => integer()();

  @override
  Set<Column> get primaryKey => {taskId, id};
}
