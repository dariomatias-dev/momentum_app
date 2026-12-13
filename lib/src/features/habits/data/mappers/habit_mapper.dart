import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/daos/habit_dao.dart';
import 'package:momentum/src/core/utils/weekday_mask.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

/// Converts habits to their rows and back.
abstract final class HabitMapper {
  /// The rows of [habit], placed at [sortIndex] in the list.
  static HabitRecord toRecord(Habit habit, {required int sortIndex}) => (
    habit: HabitRow(
      id: habit.id,
      name: habit.name,
      iconKey: habit.iconKey,
      hue: habit.hue,
      shapeKey: habit.shapeKey,
      weekdays: WeekdayMask.encode(habit.weekdays),
      target: habit.target,
      unit: habit.unit,
      reminder: habit.reminder,
      createdAt: habit.createdAt.microsecondsSinceEpoch,
      sortIndex: sortIndex,
    ),
    completions: [
      for (final day in habit.completions)
        HabitCompletionRow(habitId: habit.id, day: day),
    ],
    progress: [
      for (final MapEntry(key: day, value: count) in habit.progress.entries)
        HabitProgressRow(habitId: habit.id, day: day, count: count),
    ],
    skips: [
      for (final day in habit.skips) HabitSkipRow(habitId: habit.id, day: day),
    ],
  );

  /// The habit in [record].
  static Habit toEntity(HabitRecord record) {
    final row = record.habit;
    return Habit(
      id: row.id,
      name: row.name,
      iconKey: row.iconKey,
      hue: row.hue,
      shapeKey: row.shapeKey,
      weekdays: WeekdayMask.decode(row.weekdays),
      target: row.target,
      unit: row.unit,
      reminder: row.reminder,
      createdAt: DateTime.fromMicrosecondsSinceEpoch(row.createdAt),
      completions: {for (final item in record.completions) item.day},
      progress: {for (final item in record.progress) item.day: item.count},
      skips: {for (final item in record.skips) item.day},
    );
  }
}
