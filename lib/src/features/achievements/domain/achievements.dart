import 'dart:math';

import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/activity_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Where each milestone stands.
abstract final class Achievements {
  /// Every milestone with its progress on [today].
  static List<Achievement> evaluate(
    List<Task> tasks,
    List<Habit> habits,
    DateTime today,
  ) {
    final streak = habits.fold(
      0,
      (best, habit) => max(best, HabitInsights.bestStreak(habit, today)),
    );
    final done = ActivityInsights.tasksCompleted(tasks);
    final perfect = ActivityInsights.perfectDays(habits, today);

    return [
      for (final milestone in Milestone.values)
        Achievement(milestone, switch (milestone.kind) {
          AchievementKind.streak => streak,
          AchievementKind.tasks => done,
          AchievementKind.perfectDays => perfect,
          AchievementKind.habits => habits.length,
        }),
    ];
  }

  /// Unlocked achievements whose ids are not in [seen].
  static List<Achievement> fresh(List<Achievement> all, Set<String> seen) => [
    for (final achievement in all)
      if (achievement.unlocked && !seen.contains(achievement.id)) achievement,
  ];
}
