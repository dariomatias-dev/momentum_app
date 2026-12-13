import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/today/domain/today_plan.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_view_model.g.dart';

/// The day, derived from the tasks, the habits and the settings.
@riverpod
TodayState todayState(Ref ref) {
  final tasks = ref.watch(allTasksProvider);
  final habits = ref.watch(allHabitsProvider);
  final settings = ref.watch(currentSettingsProvider);
  // The day turns over on its own; the time is read when it is computed.
  final today = ref.watch(currentDayProvider);
  final now = ref.watch(clockProvider)();
  final summary = TodayPlan.showsSummary(settings, today)
      ? WeekSummary.of(tasks, habits, today)
      : null;

  return TodayState(
    today: today,
    open: TodayPlan.open(tasks, today),
    done: TodayPlan.done(tasks, today),
    habits: [
      for (final habit in habits)
        if (habit.isScheduledOn(today)) habit,
    ],
    progress: TodayInsights.todayProgress(tasks, habits, today),
    momentum: MomentumScore.of(tasks, habits, today),
    isEmpty: tasks.isEmpty && habits.isEmpty,
    summary: (summary?.isEmpty ?? true) ? null : summary,
    summaryKey: TodayPlan.summaryKey(today),
    planCandidates: TodayPlan.planCandidates(tasks, settings, now),
  );
}
