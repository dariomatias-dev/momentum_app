import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/tables/habits_table.dart';

/// Days a habit reached its target.
@DataClassName('HabitCompletionRow')
class HabitCompletionsTable extends Table {
  @override
  String get tableName => 'habit_completions';

  /// The habit.
  TextColumn get habitId =>
      text().references(HabitsTable, #id, onDelete: KeyAction.cascade)();

  /// The day, as `yyyy-MM-dd`.
  TextColumn get day => text()();

  @override
  Set<Column> get primaryKey => {habitId, day};
}
