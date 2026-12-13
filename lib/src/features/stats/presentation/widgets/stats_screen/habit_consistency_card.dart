import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

/// How often each habit was kept in 30 days, each in its own color.
class HabitConsistencyCard extends StatelessWidget {
  /// The rows of [rates], in the order given.
  const new({required this.rates, required this.onOpenHabit, super.key});

  /// Habits with their rate, from 0 to 1.
  final List<(Habit, double)> rates;

  /// Shows the details of the habit with this id.
  final ValueChanged<String> onOpenHabit;

  @override
  Widget build(BuildContext context) => SegmentedGroup(
    children: [
      for (final (habit, rate) in rates)
        _Row(habit: habit, rate: rate, onTap: () => onOpenHabit(habit.id)),
    ],
  );
}

/// One habit and its rate.
class _Row extends StatelessWidget {
  const new({required this.habit, required this.rate, required this.onTap});

  final Habit habit;
  final double rate;
  final VoidCallback onTap;

  static const _glyphSize = 44.0;
  static const _barHeight = 10.0;
  static const _barStroke = 4.0;
  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.md,
    AppSpacing.field,
    AppSpacing.smMd,
    AppSpacing.field,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = HabitColors.of(habit.hue, theme.brightness);
    final text = theme.textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: _padding,
        child: Row(
          children: [
            ShapeIcon(
              shape: habit.shape,
              color: scheme.primaryContainer,
              icon: habit.icon,
              iconColor: scheme.onPrimaryContainer,
              size: _glyphSize,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sm,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          habit.name,
                          style: text.titleSmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${(rate * 100).round()}%',
                        style: text.titleSmall!.emphasized.copyWith(
                          color: scheme.primary,
                        ),
                      ),
                    ],
                  ),
                  WavyLinearProgress(
                    value: rate,
                    color: scheme.primary,
                    trackColor: scheme.primaryContainer,
                    height: _barHeight,
                    strokeWidth: _barStroke,
                    semanticsLabel: context.l10n.statsConsistencySemantics(
                      habit.name,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.chevron_right_rounded,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
