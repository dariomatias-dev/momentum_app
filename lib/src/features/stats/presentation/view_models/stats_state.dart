import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

part 'stats_state.freezed.dart';

/// Everything the statistics screen shows, derived in one pass.
@freezed
abstract class StatsState with _$StatsState {
  /// The numbers of a day.
  const factory({
    required DateTime today,
    required MomentumScore score,

    /// Tasks completed on each of the last 7 days, oldest first.
    required List<int> week,

    /// Tasks and habits done per day, oldest first, ending today.
    required List<int> activity,
    required Map<TaskCategory, int> categories,

    /// Weekday with the most done, when there is any.
    required int? bestWeekday,

    /// Longest running streak.
    required int bestStreak,

    /// The habit holding [bestStreak], when there is one.
    required Habit? streakHabit,

    /// Tasks completed in 30 days.
    required int done30,

    /// Habits with their rate of 30 days, best first.
    required List<(Habit, double)> habitRates,

    /// Milestones: the reached ones first, then by closeness to the goal.
    required List<Achievement> achievements,
    required WeekSummary weekSummary,
  }) = _StatsState;

  const new _();

  /// Tasks completed in the week.
  int get weekTotal => week.fold(0, (sum, count) => sum + count);

  /// The busiest day of [activity], at least 1.
  int get maxActivity =>
      activity.fold(1, (max, count) => count > max ? count : max);

  /// Things done on [day]; zero outside [activity].
  int activityOn(DateTime day) {
    final back = Dates.daysBetween(day, today);
    if (back < 0 || back >= activity.length) return 0;
    return activity[activity.length - 1 - back];
  }

  /// How busy [day] was next to the busiest one, from 0 to 1.
  double intensity(DateTime day) => activityOn(day) / maxActivity;
}
