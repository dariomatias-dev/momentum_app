import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';

/// What stood out in the last seven days, under their chart.
class WeekCard extends StatelessWidget {
  /// The highlights of [summary].
  const new({required this.summary, super.key});

  /// The week.
  final WeekSummary summary;

  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.sm,
    AppSpacing.smMd,
    AppSpacing.sm,
    0,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final day = summary.bestDay;
    final habit = summary.strongestHabit;

    return Padding(
      padding: _padding,
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          if (day != null)
            IconLabel(
              icon: Icons.emoji_events_rounded,
              text: l10n.statsBestDay(l10n.weekdayLong(day.weekday)),
            ),
          if (habit != null)
            IconLabel(
              icon: Icons.local_fire_department_rounded,
              text: l10n.statsStrongestHabit(
                habit.name,
                (summary.strongestRate * 100).round(),
              ),
            ),
        ],
      ),
    );
  }
}
