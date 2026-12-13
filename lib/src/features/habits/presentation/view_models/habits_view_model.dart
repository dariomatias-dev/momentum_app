import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/utils/write_queue.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habits_view_model.g.dart';

/// The habits, in the order they are listed.
///
/// An intent changes the list at once and writes it behind. Intents about a
/// day act on today unless given another.
@Riverpod(keepAlive: true)
class HabitsViewModel extends _$HabitsViewModel {
  late final _writes = WriteQueue(ref.read(errorReporterProvider));

  @override
  List<Habit> build() => const [];

  /// Reads the stored habits.
  Future<void> load() async {
    state = List.unmodifiable(
      await ref.read(habitRepositoryProvider).loadAll(),
    );
  }

  /// Completes when everything changed so far has been written.
  @visibleForTesting
  Future<void> flush() => _writes.done;

  /// The habit with [id], if there is one.
  Habit? byId(String id) {
    for (final habit in state) {
      if (habit.id == id) return habit;
    }
    return null;
  }

  /// Puts [habit] last.
  void add(Habit habit) => _commit([...state, habit]);

  /// Saves the changes made to [habit].
  void update(Habit habit) => _commit([
    for (final other in state)
      if (other.id == habit.id) habit else other,
  ]);

  /// Completes or clears a day. Returns whether it is now done.
  bool toggleDay(String id, [DateTime? day]) =>
      _change(id, day, (habit, day) => habit.toggled(day));

  /// Takes one step towards the daily goal; a finished day starts over.
  /// Returns whether the day is now done.
  bool increment(String id, [DateTime? day]) =>
      _change(id, day, (habit, day) => habit.incremented(day));

  /// Takes one step back.
  void decrement(String id, [DateTime? day]) => _change(
    id,
    day,
    (habit, day) => habit.withCount(day, habit.countOn(day) - 1),
  );

  /// Takes a day off, clearing what was done in it.
  void skip(String id, [DateTime? day]) => _change(
    id,
    day,
    (habit, day) => habit.isSkippedOn(day) ? habit : habit.skipToggled(day),
  );

  /// Brings back a day taken off.
  void unskip(String id, [DateTime? day]) => _change(
    id,
    day,
    (habit, day) => habit.isSkippedOn(day) ? habit.skipToggled(day) : habit,
  );

  /// Places the habits in the order of [orderedIds]; the others go after
  /// them.
  void reorder(List<String> orderedIds) {
    final ordered = [for (final id in orderedIds) ?byId(id)];
    replaceAll([
      ...ordered,
      for (final habit in state)
        if (!orderedIds.contains(habit.id)) habit,
    ]);
  }

  /// Removes a habit and returns how to undo it.
  void Function() remove(String id) {
    final index = state.indexWhere((habit) => habit.id == id);
    if (index < 0) return () {};
    final removed = state[index];
    _commit([...state]..removeAt(index));
    return () => restore(removed, at: index);
  }

  /// Puts a removed [habit] back at the position [at].
  void restore(Habit habit, {required int at}) {
    if (byId(habit.id) != null) return;
    replaceAll([...state]..insert(at.clamp(0, state.length), habit));
  }

  /// Leaves only [habits], in this order.
  void replaceAll(List<Habit> habits) {
    final stored = List<Habit>.unmodifiable(habits);
    state = stored;
    _write(() => ref.read(habitRepositoryProvider).replaceAll(stored));
  }

  bool _change(
    String id,
    DateTime? day,
    Habit Function(Habit habit, DateTime day) change,
  ) {
    final habit = byId(id);
    if (habit == null) return false;
    final on = day ?? ref.read(clockProvider)();
    final next = change(habit, on);
    if (next != habit) update(next);
    return next.isDoneOn(on);
  }

  void _commit(List<Habit> next) {
    final before = {for (final habit in state) habit.id: habit};
    state = List.unmodifiable(next);
    final changed = [
      for (final habit in next)
        if (before[habit.id] != habit) habit,
    ];
    final removed = before.keys.toSet()
      ..removeAll([for (final habit in next) habit.id]);
    final repository = ref.read(habitRepositoryProvider);
    _write(() async {
      if (removed.isNotEmpty) await repository.deleteByIds(removed);
      if (changed.isNotEmpty) await repository.upsertAll(changed);
    });
  }

  void _write(Future<void> Function() write) =>
      _writes.add(write, context: 'Saving habits');
}
