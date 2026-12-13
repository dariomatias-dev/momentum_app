import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/features/achievements/domain/achievements.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/activity_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/stats/presentation/view_models/stats_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stats_view_model.g.dart';

/// Weeks the activity calendar shows.
const int statsHeatmapWeeks = 18;

/// The statistics, derived from the tasks and the habits.
@riverpod
StatsState statsState(Ref ref) {
  final tasks = ref.watch(allTasksProvider);
  final habits = ref.watch(allHabitsProvider);
  final today = ref.watch(currentDayProvider);

  Habit? streakHabit;
  var bestStreak = 0;
  for (final habit in habits) {
    final streak = HabitInsights.currentStreak(habit, today);
    if (streak > bestStreak) (streakHabit, bestStreak) = (habit, streak);
  }
  final achievements = Achievements.evaluate(tasks, habits, today)
    ..sort((a, b) {
      if (a.unlocked != b.unlocked) return a.unlocked ? -1 : 1;
      return b.ratio.compareTo(a.ratio);
    });

  return StatsState(
    today: today,
    score: MomentumScore.of(tasks, habits, today),
    week: ActivityInsights.completedPerDay(tasks, today, DateTime.daysPerWeek),
    activity: ActivityInsights.activity(
      tasks,
      habits,
      today,
      DateTime.daysPerWeek * statsHeatmapWeeks,
    ),
    categories: ActivityInsights.categoryBreakdown(tasks, today),
    bestWeekday: ActivityInsights.bestWeekday(tasks, habits, today),
    bestStreak: bestStreak,
    streakHabit: streakHabit,
    done30: ActivityInsights.completedPerDay(
      tasks,
      today,
      30,
    ).fold(0, (sum, count) => sum + count),
    habitRates: [
      for (final habit in habits)
        (habit, HabitInsights.completionRate(habit, today)),
    ]..sort((a, b) => b.$2.compareTo(a.$2)),
    achievements: achievements,
    weekSummary: WeekSummary.of(tasks, habits, today),
  );
}
