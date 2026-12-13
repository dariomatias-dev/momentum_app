import 'package:drift/drift.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/tables/habit_completions_table.dart';
import 'package:momentum/src/core/database/tables/habit_progress_table.dart';
import 'package:momentum/src/core/database/tables/habit_skips_table.dart';
import 'package:momentum/src/core/database/tables/habits_table.dart';

part 'habit_dao.g.dart';

/// A habit row with its daily history, oldest day first.
typedef HabitRecord = ({
  HabitRow habit,
  List<HabitCompletionRow> completions,
  List<HabitProgressRow> progress,
  List<HabitSkipRow> skips,
});

/// Reads and writes habits.
@DriftAccessor(
  tables: [
    HabitsTable,
    HabitCompletionsTable,
    HabitProgressTable,
    HabitSkipsTable,
  ],
)
class HabitDao extends DatabaseAccessor<AppDatabase> with _$HabitDaoMixin {
  /// Accesses the habits of [attachedDatabase].
  new(super.attachedDatabase);

  /// Every habit, by its place in the list.
  Future<List<HabitRecord>> loadAll() => transaction(() async {
    final habits = await (select(
      habitsTable,
    )..orderBy([(table) => OrderingTerm.asc(table.sortIndex)])).get();
    final completions = _byHabit(
      await (select(
        habitCompletionsTable,
      )..orderBy([(table) => OrderingTerm.asc(table.day)])).get(),
      (row) => row.habitId,
    );
    final progress = _byHabit(
      await (select(
        habitProgressTable,
      )..orderBy([(table) => OrderingTerm.asc(table.day)])).get(),
      (row) => row.habitId,
    );
    final skips = _byHabit(
      await (select(
        habitSkipsTable,
      )..orderBy([(table) => OrderingTerm.asc(table.day)])).get(),
      (row) => row.habitId,
    );
    return [
      for (final habit in habits)
        (
          habit: habit,
          completions: completions[habit.id] ?? const [],
          progress: progress[habit.id] ?? const [],
          skips: skips[habit.id] ?? const [],
        ),
    ];
  });

  /// The place of each habit in the list, by id.
  Future<Map<String, int>> sortIndexes() async => {
    for (final habit in await select(habitsTable).get())
      habit.id: habit.sortIndex,
  };

  static Map<String, List<T>> _byHabit<T>(
    List<T> rows,
    String Function(T) habitId,
  ) {
    final grouped = <String, List<T>>{};
    for (final row in rows) {
      grouped.putIfAbsent(habitId(row), () => []).add(row);
    }
    return grouped;
  }

  /// Adds [records], replacing the habits with the same ids and their
  /// history.
  Future<void> upsertAll(List<HabitRecord> records) => transaction(() async {
    final ids = [for (final record in records) record.habit.id];
    await (delete(
      habitCompletionsTable,
    )..where((table) => table.habitId.isIn(ids))).go();
    await (delete(
      habitProgressTable,
    )..where((table) => table.habitId.isIn(ids))).go();
    await (delete(
      habitSkipsTable,
    )..where((table) => table.habitId.isIn(ids))).go();
    await batch((batch) {
      batch
        ..insertAllOnConflictUpdate(habitsTable, [
          // As a data class, a null would be left out of the update and
          // the old value would stay.
          for (final record in records) record.habit.toCompanion(false),
        ])
        ..insertAll(habitCompletionsTable, [
          for (final record in records) ...record.completions,
        ])
        ..insertAll(habitProgressTable, [
          for (final record in records) ...record.progress,
        ])
        ..insertAll(habitSkipsTable, [
          for (final record in records) ...record.skips,
        ]);
    });
  });

  /// Removes the habits with [ids]; their history goes with them.
  Future<void> deleteByIds(Set<String> ids) =>
      (delete(habitsTable)..where((table) => table.id.isIn(ids))).go();

  /// Leaves only [records].
  Future<void> replaceAll(List<HabitRecord> records) => transaction(() async {
    await clear();
    await upsertAll(records);
  });

  /// Removes every habit.
  Future<void> clear() => delete(habitsTable).go();
}
