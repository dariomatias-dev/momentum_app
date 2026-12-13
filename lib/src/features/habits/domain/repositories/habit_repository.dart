import 'package:momentum/src/features/habits/domain/entities/habit.dart';

/// Where habits are kept. Their order is the one they are listed in.
abstract interface class HabitRepository {
  /// Every habit, in order.
  Future<List<Habit>> loadAll();

  /// Adds [habits], replacing the ones with the same ids.
  Future<void> upsertAll(List<Habit> habits);

  /// Removes the habits with [ids].
  Future<void> deleteByIds(Set<String> ids);

  /// Leaves only [habits], in this order.
  Future<void> replaceAll(List<Habit> habits);

  /// Removes every habit.
  Future<void> clear();
}
