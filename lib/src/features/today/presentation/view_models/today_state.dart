import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

part 'today_state.freezed.dart';

/// What the Today screen shows.
@freezed
abstract class TodayState with _$TodayState {
  /// The day as of now.
  const factory({
    required DateTime today,

    /// Open tasks, in the order of the day.
    required List<Task> open,

    /// Tasks finished today.
    required List<Task> done,

    /// Habits scheduled for today.
    required List<Habit> habits,
    required Progress progress,
    required MomentumScore momentum,

    /// Without any task or habit yet: the welcome shows.
    required bool isEmpty,

    /// The recap of the week, when it is due.
    required WeekSummary? summary,

    /// Identifies the week of [summary], to dismiss it.
    required String summaryKey,

    /// Tasks offered to move to tomorrow; empty when the offer is not due.
    required List<Task> planCandidates,
  }) = _TodayState;
}
