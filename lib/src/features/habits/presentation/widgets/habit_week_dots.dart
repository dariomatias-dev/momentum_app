import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

/// The last seven days of a habit, today last.
class HabitWeekDots extends StatelessWidget {
  /// The days up to [today].
  const new({
    required this.habit,
    required this.today,
    required this.scheme,
    super.key,
  });

  /// The habit.
  final Habit habit;

  /// The last day shown.
  final DateTime today;

  /// The palette of the habit.
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      for (var back = DateTime.daysPerWeek - 1; back >= 0; back--)
        _Dot(
          habit: habit,
          scheme: scheme,
          day: Dates.addDays(today, -back),
          isToday: back == 0,
        ),
    ],
  );
}

/// The weekday letter over the state of the day.
class _Dot extends StatelessWidget {
  const new({
    required this.habit,
    required this.scheme,
    required this.day,
    required this.isToday,
  });

  final Habit habit;
  final ColorScheme scheme;
  final DateTime day;
  final bool isToday;

  static const _size = 22.0;
  static const _ringSize = 18.0;
  static const _restSize = 6.0;
  static const _ringWidth = 2.0;
  static const _todayRingOpacity = 0.6;

  @override
  Widget build(BuildContext context) {
    final skipped = habit.isSkippedOn(day);
    final due = habit.isScheduledOn(day) && !skipped;

    return Column(
      children: [
        Text(
          context.l10n.weekdayLetter(day.weekday),
          style: Theme.of(context).textTheme.labelSmall!.copyWith(
            color: isToday ? scheme.primary : scheme.onSurfaceVariant,
            fontWeight: isToday ? FontWeight.w900 : null,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        SizedBox.square(
          dimension: _size,
          child: skipped
              ? Icon(
                  Icons.beach_access_rounded,
                  size: AppSizes.iconSm,
                  color: scheme.onSurfaceVariant,
                )
              : habit.isDoneOn(day)
              ? ShapeBlob(
                  shape: habit.shape,
                  color: scheme.primary,
                  size: _size,
                )
              : Center(
                  child: Container(
                    width: due ? _ringSize : _restSize,
                    height: due ? _ringSize : _restSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: due ? null : scheme.outlineVariant,
                      border: due
                          ? Border.all(
                              color: isToday
                                  ? scheme.primary.withValues(
                                      alpha: _todayRingOpacity,
                                    )
                                  : scheme.outline,
                              width: _ringWidth,
                            )
                          : null,
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
