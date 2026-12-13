import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// How busy each day of the last weeks was, and the weekday that usually is
/// the busiest.
class ActivityHeatmapCard extends StatelessWidget {
  /// The calendar of [weeks] ending [today].
  const new({
    required this.today,
    required this.weeks,
    required this.activityOn,
    required this.intensity,
    required this.bestWeekday,
    super.key,
  });

  /// The last day shown.
  final DateTime today;

  /// Columns of the calendar.
  final int weeks;

  /// Things done on a day.
  final int Function(DateTime day) activityOn;

  /// How busy a day was, from 0 to 1.
  final double Function(DateTime day) intensity;

  /// From [DateTime.monday], when there is one.
  final int? bestWeekday;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final best = bestWeekday;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            RepaintBoundary(
              child: CalendarHeatmap(
                end: today,
                weeks: weeks,
                cellGap: AppSpacing.xxsPlus,
                weekdayLabels: [
                  for (var day = 1; day <= DateTime.daysPerWeek; day++)
                    l10n.weekdayShort(day),
                ],
                monthLabel: l10n.monthShort,
                intensity: intensity,
                dayLabel: (day) =>
                    l10n.statsDayActivity(l10n.dayMonth(day), activityOn(day)),
                lessLabel: l10n.statsLegendLess,
                moreLabel: l10n.statsLegendMore,
              ),
            ),
            if (best != null)
              IconLabel(
                icon: Icons.insights_rounded,
                text: l10n.statsBestWeekday(l10n.weekdayLong(best)),
              ),
          ],
        ),
      ),
    );
  }
}
