import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/domain/repositories/habit_repository.dart';

/// In-memory [HabitRepository].
class FakeHabitRepository implements HabitRepository {
  /// Starts with [initial].
  new([List<Habit> initial = const []]) : stored = [...initial];

  /// What is stored, in order.
  List<Habit> stored;

  @override
  Future<List<Habit>> loadAll() async => [...stored];

  @override
  Future<void> upsertAll(List<Habit> habits) async {
    for (final habit in habits) {
      final at = stored.indexWhere((item) => item.id == habit.id);
      at < 0 ? stored.add(habit) : stored[at] = habit;
    }
  }

  @override
  Future<void> deleteByIds(Set<String> ids) async =>
      stored.removeWhere((item) => ids.contains(item.id));

  @override
  Future<void> replaceAll(List<Habit> habits) async => stored = [...habits];

  @override
  Future<void> clear() async => stored.clear();
}
