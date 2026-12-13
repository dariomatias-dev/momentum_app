import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';

/// Completions per weekday over the last eight weeks.
class WeekdaySection extends StatelessWidget {
  /// The chart of [stats].
  const new({required this.stats, super.key});

  /// The numbers.
  final HabitDetailStats stats;

  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.smMd,
    AppSpacing.lg,
    AppSpacing.smMd,
    AppSpacing.smMd,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Card(
      child: Padding(
        padding: _padding,
        child: SpringBarChart(
          values: stats.perWeekday,
          labels: [
            for (var day = 1; day <= DateTime.daysPerWeek; day++)
              l10n.weekdayLetter(day),
          ],
          highlight: stats.today.weekday - 1,
          semanticsLabel: l10n.habitWeekdayChart,
        ),
      ),
    );
  }
}
