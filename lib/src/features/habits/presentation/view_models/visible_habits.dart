import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'visible_habits.g.dart';

/// The habits of [habits] that [filter] lets through on [day], in the same
/// order.
List<Habit> filterHabits(
  List<Habit> habits,
  HabitsFilter filter,
  DateTime day,
) => [
  for (final habit in habits)
    if (filter.matches(habit, day)) habit,
];

/// The habits the screen lists.
@riverpod
List<Habit> visibleHabits(Ref ref) => filterHabits(
  ref.watch(habitsViewModelProvider),
  ref.watch(habitsFilteringProvider),
  ref.watch(currentDayProvider),
);
