import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/utils/dates.dart';

/// The tasks completed in the last seven days. Tapping a bar picks its day
/// and the caption below says it, so the chart reads as an answer.
class TasksPerDayCard extends StatefulWidget {
  /// The chart of [week], oldest first, ending [today].
  const new({required this.week, required this.today, super.key});

  /// Tasks completed per day.
  final List<int> week;

  /// The day of the last value.
  final DateTime today;

  @override
  State<TasksPerDayCard> createState() => _TasksPerDayCardState();
}

class _TasksPerDayCardState extends State<TasksPerDayCard> {
  static const _chartHeight = 180.0;
  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.smMd,
    AppSpacing.lg,
    AppSpacing.smMd,
    AppSpacing.md,
  );

  late int _picked = widget.week.length - 1;

  DateTime _day(int index) =>
      Dates.addDays(widget.today, index - (widget.week.length - 1));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final day = _day(_picked);
    final spec = Motion.effects(context);
    final caption = l10n.statsDayCaption(
      Dates.sameDay(day, widget.today)
          ? l10n.dayToday
          : l10n.weekdayLong(day.weekday),
      widget.week[_picked],
    );

    return Card(
      child: Padding(
        padding: _padding,
        child: Column(
          spacing: AppSpacing.smMd,
          children: [
            SpringBarChart(
              values: widget.week,
              labels: [
                for (var i = 0; i < widget.week.length; i++)
                  l10n.weekdayLetter(_day(i).weekday),
              ],
              highlight: _picked,
              height: _chartHeight,
              semanticsLabel: l10n.statsTasksPerDayChart,
              onSelected: (index) => setState(() => _picked = index),
            ),
            Semantics(
              liveRegion: true,
              child: AnimatedSwitcher(
                duration: spec.duration,
                switchInCurve: spec.curve,
                child: Text(
                  caption,
                  key: ValueKey(_picked),
                  style: theme.textTheme.labelLarge!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
