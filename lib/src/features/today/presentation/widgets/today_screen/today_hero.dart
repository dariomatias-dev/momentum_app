import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_hero_content.dart';

/// The headline card of the day, celebrating when everything is done.
class TodayHero extends ConsumerWidget {
  /// The progress of the day.
  const new({super.key});

  // The shape gets livelier as the day fills up.
  static MShape _shapeOf(Progress progress) {
    if (progress.isComplete) return MShape.sunny;
    return progress.ratio >= 0.5 ? MShape.cookie12 : MShape.cookie9;
  }

  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.lgXl,
    AppSpacing.lgXl,
    AppSpacing.lg,
    AppSpacing.lg,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only what changes the card itself: the numbers follow on their own.
    final (shape, complete) = ref.watch(
      todayStateProvider.select(
        (day) => (_shapeOf(day.progress), day.progress.isComplete),
      ),
    );
    final scheme = Theme.of(context).colorScheme;

    return ShapeConfetti(
      play: complete,
      colors: [
        HeroSurface.foreground(scheme),
        scheme.inversePrimary,
        scheme.tertiaryContainer,
        scheme.secondaryContainer,
        scheme.inversePrimary,
      ],
      child: HeroSurface(
        primaryShape: shape,
        padding: _padding,
        child: TodayHeroContent(shape: shape),
      ),
    );
  }
}
