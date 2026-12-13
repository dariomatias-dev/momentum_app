import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';

/// One milestone: in color once reached, locked with its progress before.
class AchievementBadge extends StatelessWidget {
  /// The badge of [achievement].
  const new({required this.achievement, super.key});

  /// The milestone and how far it is.
  final Achievement achievement;

  static const _ringStroke = 3.0;
  static const _lockedGlyph = 44.0;
  static const _reachedOpacity = 0.8;
  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.sm,
    AppSpacing.md,
    AppSpacing.sm,
    AppSpacing.smMd,
  );

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final milestone = achievement.milestone;
    final unlocked = achievement.unlocked;
    final title = milestone.title(l10n);
    final description = milestone.description(l10n);

    return Semantics(
      label: l10n.achievementSemantics(
        title,
        description,
        unlocked
            ? l10n.achievementUnlocked
            : l10n.achievementProgressSemantics(
                achievement.value,
                milestone.goal,
              ),
      ),
      excludeSemantics: true,
      child: Tooltip(
        message: description,
        child: Card(
          margin: EdgeInsets.zero,
          color: unlocked ? scheme.tertiaryContainer : scheme.card,
          child: Padding(
            padding: _padding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    if (!unlocked)
                      SizedBox.square(
                        dimension: AppSizes.glyphMd,
                        child: CircularProgressIndicator(
                          value: achievement.ratio,
                          strokeWidth: _ringStroke,
                          strokeCap: StrokeCap.round,
                          color: scheme.primary,
                          backgroundColor: scheme.surfaceContainerHighest,
                        ),
                      ),
                    ShapeIcon(
                      shape: milestone.kind.shape,
                      color: unlocked
                          ? scheme.tertiary
                          : scheme.surfaceContainerHighest,
                      icon: unlocked ? milestone.kind.icon : Icons.lock_rounded,
                      iconColor: unlocked
                          ? scheme.onTertiary
                          : scheme.onSurfaceVariant,
                      size: unlocked ? AppSizes.glyphMd : _lockedGlyph,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.smPlus),
                Text(
                  title,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: text.labelLarge!.copyWith(
                    color: unlocked
                        ? scheme.onTertiaryContainer
                        : scheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  unlocked
                      ? l10n.achievementUnlocked
                      : l10n.achievementProgress(
                          achievement.value,
                          milestone.goal,
                        ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.labelSmall!.copyWith(
                    color: unlocked
                        ? scheme.onTertiaryContainer.withValues(
                            alpha: _reachedOpacity,
                          )
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
