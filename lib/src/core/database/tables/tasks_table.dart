import 'package:drift/drift.dart';

/// Tasks. Instants are microseconds since the epoch, so they read back
/// exactly; days are `yyyy-MM-dd`.
@DataClassName('TaskRow')
class TasksTable extends Table {
  @override
  String get tableName => 'tasks';

  /// Task id.
  TextColumn get id => text()();

  /// Title.
  TextColumn get title => text()();

  /// Notes.
  TextColumn get notes => text()();

  /// Name of the priority.
  TextColumn get priority => text()();

  /// Name of the category.
  TextColumn get category => text()();

  /// Day it is due.
  TextColumn get due => text().nullable()();

  /// Time it is due, in minutes after midnight.
  IntColumn get time => integer().nullable()();

  /// Kind of recurrence, when it repeats.
  TextColumn get recurrenceKind => text().nullable()();

  /// Weekdays of a weekly recurrence, bit 0 being Monday.
  IntColumn get recurrenceWeekdays => integer().nullable()();

  /// Day of a monthly recurrence.
  IntColumn get recurrenceMonthDay => integer().nullable()();

  /// Shared by the occurrences of a recurring task.
  TextColumn get seriesId => text().nullable()();

  /// Whether to notify about it.
  BoolColumn get remind => boolean()();

  /// Place in the order chosen by hand.
  RealColumn get position => real().nullable()();

  /// When it was created.
  IntColumn get createdAt => integer()();

  /// When it was completed.
  IntColumn get completedAt => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
