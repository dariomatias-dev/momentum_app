import 'package:drift/drift.dart';

/// Habits, without their daily history.
@DataClassName('HabitRow')
class HabitsTable extends Table {
  @override
  String get tableName => 'habits';

  /// Habit id.
  TextColumn get id => text()();

  /// Name.
  TextColumn get name => text()();

  /// Key of the icon.
  TextColumn get iconKey => text()();

  /// Hue of its color.
  RealColumn get hue => real()();

  /// Key of the shape.
  TextColumn get shapeKey => text()();

  /// Scheduled weekdays, bit 0 being Monday.
  IntColumn get weekdays => integer()();

  /// Times a day it takes to complete.
  IntColumn get target => integer()();

  /// What a counter counts.
  TextColumn get unit => text()();

  /// Time to be reminded, in minutes after midnight.
  IntColumn get reminder => integer().nullable()();

  /// When it was created, in microseconds since the epoch.
  IntColumn get createdAt => integer()();

  /// Place in the list.
  IntColumn get sortIndex => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
