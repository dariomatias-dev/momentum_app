import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/tables/habits_table.dart';

/// Count of the days a habit was started but not completed.
@DataClassName('HabitProgressRow')
class HabitProgressTable extends Table {
  @override
  String get tableName => 'habit_progress';

  /// The habit.
  TextColumn get habitId =>
      text().references(HabitsTable, #id, onDelete: KeyAction.cascade)();

  /// The day, as `yyyy-MM-dd`.
  TextColumn get day => text()();

  /// Times done.
  IntColumn get count => integer()();

  @override
  Set<Column> get primaryKey => {habitId, day};
}
