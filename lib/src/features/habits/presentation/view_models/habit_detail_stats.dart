import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habit_detail_stats.freezed.dart';
part 'habit_detail_stats.g.dart';

const int _weekdayWindow = 8 * DateTime.daysPerWeek;

/// What the detail screen derives from one habit.
@freezed
abstract class HabitDetailStats with _$HabitDetailStats {
  /// The numbers of a day.
  const factory({
    required DateTime today,

    /// The day the habit was created.
    required DateTime created,
    required bool doneToday,
    required bool skippedToday,
    required int currentStreak,
    required int bestStreak,

    /// Share of the due days done in the last 30, from 0 to 1.
    required double rate30,

    /// Completions per weekday over the last 8 weeks, Monday first.
    required List<int> perWeekday,
  }) = _HabitDetailStats;

  /// The numbers of [habit] as of [today].
  factory of(Habit habit, DateTime today) {
    final perWeekday = List<int>.filled(DateTime.daysPerWeek, 0);
    for (var back = 0; back < _weekdayWindow; back++) {
      final day = Dates.addDays(today, -back);
      if (habit.isDoneOn(day)) perWeekday[day.weekday - 1]++;
    }
    return HabitDetailStats(
      today: today,
      created: Dates.dayOf(habit.createdAt),
      doneToday: habit.isDoneOn(today),
      skippedToday: habit.isSkippedOn(today),
      currentStreak: HabitInsights.currentStreak(habit, today),
      bestStreak: HabitInsights.bestStreak(habit, today),
      rate30: HabitInsights.completionRate(habit, today),
      perWeekday: perWeekday,
    );
  }
}

/// The numbers of the habit with [id], or null when there is none. Computed
/// again only when that habit or the day changes.
@riverpod
HabitDetailStats? habitDetailStats(Ref ref, String id) {
  final habit = ref.watch(
    habitsViewModelProvider.select(
      (habits) => habits.where((habit) => habit.id == id).firstOrNull,
    ),
  );
  final today = ref.watch(currentDayProvider);
  return habit == null ? null : HabitDetailStats.of(habit, today);
}
