import 'package:momentum/src/core/database/daos/habit_dao.dart';
import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/features/habits/data/mappers/habit_mapper.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/domain/repositories/habit_repository.dart';

/// [HabitRepository] on the local database.
class HabitRepositoryImpl implements HabitRepository {
  /// Keeps habits through [dao].
  const new(this.dao, this.reporter);

  /// The habit tables.
  final HabitDao dao;

  /// Where unreadable rows are reported.
  final ErrorReporter reporter;

  @override
  Future<List<Habit>> loadAll() async {
    final habits = <Habit>[];
    for (final record in await dao.loadAll()) {
      // One unreadable row must not keep the app from opening.
      try {
        habits.add(HabitMapper.toEntity(record));
      } on Object catch (error, stackTrace) {
        reporter.report(
          error,
          stackTrace,
          context: 'Reading habit ${record.habit.id}',
        );
      }
    }
    return habits;
  }

  @override
  Future<void> upsertAll(List<Habit> habits) =>
      dao.attachedDatabase.transaction(() async {
        // A habit already listed keeps its place; a new one goes last.
        final places = await dao.sortIndexes();
        var next = places.values.fold(0, (end, at) => at < end ? end : at + 1);
        await dao.upsertAll([
          for (final habit in habits)
            HabitMapper.toRecord(habit, sortIndex: places[habit.id] ?? next++),
        ]);
      });

  @override
  Future<void> deleteByIds(Set<String> ids) => dao.deleteByIds(ids);

  @override
  Future<void> replaceAll(List<Habit> habits) => dao.replaceAll([
    for (final (index, habit) in habits.indexed)
      HabitMapper.toRecord(habit, sortIndex: index),
  ]);

  @override
  Future<void> clear() => dao.clear();
}
