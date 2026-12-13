import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_counter.dart';

/// The avatar of a habit on a day: its shape, which turns into a check once
/// done, a counter while under way and a parasol on a day off.
class HabitGlyph extends StatelessWidget {
  /// The avatar of [habit] on [day].
  const new({
    required this.habit,
    required this.day,
    this.size = AppSizes.glyphLg,
    this.heroTag,
    super.key,
  });

  /// The habit.
  final Habit habit;

  /// The day it speaks of.
  final DateTime day;

  /// Width and height.
  final double size;

  /// Set to fly between screens.
  final Object? heroTag;

  static const _iconShare = 0.44;
  static const _offIconShare = 0.4;
  static const _countShare = 0.24;
  static const _doneTurn = 0.125;
  static const _burstSpread = 0.8;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = HabitColors.of(habit.hue, theme.brightness);
    final done = habit.isDoneOn(day);
    if (!done && habit.isSkippedOn(day)) {
      return SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            shape: PolarShapeBorder(habit.shape),
          ),
          child: Icon(
            Icons.beach_access_rounded,
            size: size * _offIconShare,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    final spec = Motion.spatialFast(context);
    final count = habit.countOn(day);
    Widget glyph = BurstOnActivate(
      active: done,
      color: scheme.primary,
      spread: _burstSpread,
      child: AnimatedShape(
        shape: done ? MShape.sunny : habit.shape,
        color: done ? scheme.primary : scheme.primaryContainer,
        size: size,
        rotation: done ? _doneTurn : 0,
        child: AnimatedSwitcher(
          duration: spec.duration,
          switchInCurve: spec.curve,
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: habit.isCounter && !done && count > 0
              ? Text(
                  '$count/${habit.target}',
                  key: const ValueKey('count'),
                  style: theme.textTheme.titleSmall!.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                    fontSize: size * _countShare,
                  ),
                )
              : Icon(
                  done ? Icons.check_rounded : habit.icon,
                  key: ValueKey(done),
                  size: size * _iconShare,
                  color: done ? scheme.onPrimary : scheme.onPrimaryContainer,
                ),
        ),
      ),
    );
    if (habit.isCounter && !done) {
      glyph = HabitCounter(
        share: habit.ratioOn(day),
        size: size,
        color: scheme.primary,
        child: glyph,
      );
    }
    return heroTag == null ? glyph : Hero(tag: heroTag!, child: glyph);
  }
}
