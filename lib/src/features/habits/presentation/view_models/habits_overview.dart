import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habits_overview.freezed.dart';
part 'habits_overview.g.dart';

/// The numbers over every habit, whatever the list is filtered by.
@freezed
abstract class HabitsOverview with _$HabitsOverview {
  /// The numbers of a day.
  const factory({
    /// Current streak per habit id.
    required Map<String, int> streaks,

    /// Habits expected today.
    required int scheduled,

    /// Those of them already done.
    required int done,
  }) = _HabitsOverview;

  const new _();

  /// The longest running streak.
  int get bestStreak => streaks.values.fold(0, math.max);

  /// Share of today's habits done, from 0 to 1.
  double get ratio => scheduled == 0 ? 0 : done / scheduled;
}

/// Computed once per change and shared by the summary and every card.
@riverpod
HabitsOverview habitsOverview(Ref ref) {
  final habits = ref.watch(habitsViewModelProvider);
  final today = ref.watch(currentDayProvider);
  final due = habits.where((habit) => habit.isDueOn(today));
  return HabitsOverview(
    streaks: {
      for (final habit in habits)
        habit.id: HabitInsights.currentStreak(habit, today),
    },
    scheduled: due.length,
    done: due.where((habit) => habit.isDoneOn(today)).length,
  );
}
