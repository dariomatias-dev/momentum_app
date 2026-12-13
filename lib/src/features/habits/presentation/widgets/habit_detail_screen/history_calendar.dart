import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';

/// The calendar of the history: a tap checks a day, holding takes it off.
class HistoryCalendar extends ConsumerWidget {
  /// The history of [habit].
  const new({required this.habit, required this.stats, super.key});

  /// The habit.
  final Habit habit;

  /// Its numbers.
  final HabitDetailStats stats;

  static const _weeks = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.smMd,
          children: [
            RepaintBoundary(
              child: CalendarHeatmap(
                end: stats.today,
                weeks: _weeks,
                weekdayLabels: [
                  for (var day = 1; day <= DateTime.daysPerWeek; day++)
                    l10n.weekdayShort(day),
                ],
                monthLabel: l10n.monthShort,
                dayLabel: (day) {
                  final date = l10n.dayMonth(day);
                  if (habit.isDoneOn(day)) return l10n.habitDayDone(date);
                  if (habit.isSkippedOn(day)) {
                    return l10n.habitDaySkipped(date);
                  }
                  return l10n.habitDayOpen(date);
                },
                intensity: (day) => habit.isDoneOn(day) ? 1 : 0,
                isMarked: habit.isDoneOn,
                isOutlined: habit.isSkippedOn,
                isDisabled: (day) =>
                    !habit.isScheduledOn(day) || day.isBefore(stats.created),
                onTapDay: (day) => toggleHabitDay(context, ref, habit, day),
                onLongPressDay: (day) =>
                    toggleHabitDayOff(context, ref, habit, day),
              ),
            ),
            Text(
              l10n.habitHistoryHint,
              style: Theme.of(context).textTheme.bodySmall!
                  .copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
