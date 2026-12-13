import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/daos/habit_dao.dart';
import 'package:momentum/src/core/database/daos/task_dao.dart';
import 'package:momentum/src/core/database/tables/habit_completions_table.dart';
import 'package:momentum/src/core/database/tables/habit_progress_table.dart';
import 'package:momentum/src/core/database/tables/habit_skips_table.dart';
import 'package:momentum/src/core/database/tables/habits_table.dart';
import 'package:momentum/src/core/database/tables/subtasks_table.dart';
import 'package:momentum/src/core/database/tables/tasks_table.dart';

part 'app_database.g.dart';

/// The name of the database file.
const appDatabaseFileName = 'momentum.sqlite';

/// The local database of tasks and habits.
///
/// The connection is handed in, so a test can open it in memory.
@DriftDatabase(
  tables: [
    TasksTable,
    SubtasksTable,
    HabitsTable,
    HabitCompletionsTable,
    HabitProgressTable,
    HabitSkipsTable,
  ],
  daos: [TaskDao, HabitDao],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database over [executor].
  new(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    // SQLite leaves foreign keys off unless asked, on every connection.
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );
}
