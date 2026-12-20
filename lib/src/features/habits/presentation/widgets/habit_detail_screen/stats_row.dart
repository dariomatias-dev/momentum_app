import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';

/// The record and the 30-day rate side by side.
class StatsRow extends StatelessWidget {
  /// The two headline numbers of [stats].
  const new({required this.stats, super.key});

  /// The numbers.
  final HabitDetailStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // Equal heights, as a label may take a second line in a narrow pane.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.smMd,
        children: [
          Expanded(
            child: _Tile(
              label: l10n.habitRecordDays,
              value: '${stats.bestStreak}',
              shape: MShape.sunny,
              icon: Icons.emoji_events_rounded,
            ),
          ),
          Expanded(
            child: _Tile(
              label: l10n.habitRate30Days,
              value: '${(stats.rate30 * 100).round()}%',
              shape: MShape.clover4,
              icon: Icons.percent_rounded,
            ),
          ),
        ],
      ),
    );
  }
}

/// Icon, value and label of one number.
class _Tile extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.shape,
    required this.icon,
  });

  final String label;
  final String value;
  final MShape shape;
  final IconData icon;

  static const _glyphSize = 44.0;
  static const _iconSize = 22.0;
  static const _lineHeight = 1.1;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      color: scheme.card,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          spacing: AppSpacing.smMd,
          children: [
            ShapeIcon(
              shape: shape,
              color: scheme.primaryContainer,
              icon: icon,
              iconColor: scheme.onPrimaryContainer,
              size: _glyphSize,
              iconSize: _iconSize,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: text.headlineSmall!.emphasized.copyWith(
                      color: scheme.onSurface,
                      height: _lineHeight,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelMedium!.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
