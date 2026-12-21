import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/momentum_info_sheet.dart';

/// The score of the week and how it changed since the week before.
class MomentumCard extends StatelessWidget {
  /// The headline of the statistics.
  const new({required this.score, super.key});

  /// This week's score.
  final MomentumScore score;

  static const _scoreSize = 88.0;
  static const _barHeight = 6.0;
  static const _outOfOpacity = 0.7;
  static const _trackOpacity = 0.2;
  static const _pillOpacity = 0.16;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final ink = HeroSurface.foreground(scheme);
    final l10n = context.l10n;
    final delta = score.delta;
    final down = delta != null && delta < 0;
    final spec = Motion.spatialSlow(context);

    return HeroSurface(
      secondaryShape: MShape.sunny,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: AppSpacing.xsPlus,
            children: [
              Icon(Icons.bolt_rounded, size: AppSizes.iconLg, color: ink),
              Expanded(
                child: Text(
                  l10n.statsMomentumTitle,
                  style: text.titleMedium!.copyWith(color: ink),
                ),
              ),
              IconButton(
                tooltip: l10n.statsMomentumInfo,
                color: ink,
                onPressed: () => showMomentumInfo(context),
                icon: const Icon(Icons.info_outline_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Large text shrinks the score rather than cutting it off.
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              spacing: AppSpacing.xsPlus,
              children: [
                AnimatedNumber(
                  value: score.score,
                  style: text.displayLarge!.emphasized.copyWith(
                    color: ink,
                    fontSize: _scoreSize,
                    height: 1,
                  ),
                ),
                Text(
                  '/100',
                  style: text.titleLarge!.copyWith(
                    color: ink.withValues(alpha: _outOfOpacity),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // A still bar: the score at a glance, with nothing idling.
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: SizedBox(
              height: _barHeight,
              width: double.infinity,
              child: ColoredBox(
                color: ink.withValues(alpha: _trackOpacity),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: score.score / 100),
                  duration: spec.duration,
                  curve: spec.curve,
                  builder: (context, value, _) => FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: value.clamp(0, 1),
                    heightFactor: 1,
                    child: ColoredBox(color: ink),
                  ),
                ),
              ),
            ),
          ),
          // The first week has nothing to be compared with.
          if (delta != null) ...[
            const SizedBox(height: AppSpacing.md),
            StatusPill(
              icon: momentumTrend(delta),
              label: l10n.momentum(delta),
              foreground: down ? scheme.onErrorContainer : ink,
              background: down
                  ? scheme.errorContainer
                  : ink.withValues(alpha: _pillOpacity),
            ),
          ],
        ],
      ),
    );
  }
}
