import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/today/domain/day_stage.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';

/// The numbers inside the headline card of the day.
class TodayHeroContent extends ConsumerWidget {
  /// The content around [shape].
  const new({required this.shape, super.key});

  /// The shape inside the ring.
  final MShape shape;

  static const _ringSize = 112.0;
  static const double _ringStroke = AppSpacing.sm;
  static const _ringWaves = 10;
  static const _ringAmplitude = 2.5;
  static const _shapeSize = 70.0;
  static const _shapeTurn = 0.25;
  static const _labelOpacity = 0.8;
  static const _messageOpacity = 0.9;
  static const _trackOpacity = 0.22;
  static const _shapeOpacity = 0.16;
  static const _numberHeight = 1.1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (done, total, score, momentum) = ref.watch(
      todayStateProvider.select(
        (day) => (
          day.progress.done,
          day.progress.total,
          day.progress.score,
          day.momentum.score,
        ),
      ),
    );
    final progress = ref.read(todayStateProvider).progress;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final color = HeroSurface.foreground(scheme);
    final l10n = context.l10n;
    final percent = (progress.ratio * 100).round();
    final message = DayStage.of(progress).message(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.todayHeroTitle,
                    style: text.labelLarge?.copyWith(
                      color: color.withValues(alpha: _labelOpacity),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AnimatedNumber(
                    value: percent,
                    suffix: '%',
                    style: text.displayMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                      height: _numberHeight,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xsPlus),
                  AnimatedSwitcher(
                    duration: Motion.effectsSlow(context).duration,
                    child: Text(
                      message,
                      key: ValueKey(message),
                      style: text.bodyMedium?.copyWith(
                        color: color.withValues(alpha: _messageOpacity),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.smMd),
            Semantics(
              value: '$percent%',
              child: WavyCircularProgress(
                value: progress.ratio,
                size: _ringSize,
                strokeWidth: _ringStroke,
                amplitude: progress.isComplete ? 0 : _ringAmplitude,
                waves: _ringWaves,
                color: color,
                trackColor: color.withValues(alpha: _trackOpacity),
                semanticsLabel: l10n.todayHeroSemantics,
                child: AnimatedShape(
                  shape: shape,
                  color: color.withValues(alpha: _shapeOpacity),
                  size: _shapeSize,
                  rotation: progress.ratio * _shapeTurn,
                  child: Text(
                    '$done/$total',
                    style: text.titleMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Flexible(
              child: StatusPill(
                icon: Icons.task_alt_rounded,
                label: l10n.todayHeroItems(done, total),
                foreground: color,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: StatusPill(
                icon: Icons.bolt_rounded,
                label: l10n.todayHeroMomentum(momentum),
                foreground: color,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
