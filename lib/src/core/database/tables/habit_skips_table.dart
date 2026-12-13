import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/tables/habits_table.dart';

/// Days a habit was taken off.
@DataClassName('HabitSkipRow')
class HabitSkipsTable extends Table {
  @override
  String get tableName => 'habit_skips';

  /// The habit.
  TextColumn get habitId =>
      text().references(HabitsTable, #id, onDelete: KeyAction.cascade)();

  /// The day, as `yyyy-MM-dd`.
  TextColumn get day => text()();

  @override
  Set<Column> get primaryKey => {habitId, day};
}
