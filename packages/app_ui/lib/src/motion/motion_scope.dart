import 'package:app_ui/src/motion/app_springs.dart';
import 'package:material_ui/material_ui.dart';

/// Exposes the motion preference below it: the in-app "reduce animations"
/// setting, combined with the system's.
class MotionScope extends InheritedWidget {
  /// Applies [reduceMotion] to [child].
  const new({required this.reduceMotion, required super.child, super.key});

  /// Whether the in-app setting asks for reduced motion.
  final bool reduceMotion;

  /// Whether motion is reduced, by the app setting or by the system.
  static bool reducedOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MotionScope>();
    return (scope?.reduceMotion ?? false) ||
        MediaQuery.maybeDisableAnimationsOf(context) == true;
  }

  @override
  bool updateShouldNotify(MotionScope oldWidget) =>
      reduceMotion != oldWidget.reduceMotion;
}

/// Springs for the current context, collapsing to instant changes when
/// motion is reduced.
abstract final class Motion {
  static SpringSpec _spec(BuildContext context, SpringCurve curve) =>
      MotionScope.reducedOf(context)
      ? SpringSpec.instant
      : SpringSpec(curve, curve.duration);

  /// [MotionTokens.spatialFast], or instant.
  static SpringSpec spatialFast(BuildContext context) =>
      _spec(context, MotionTokens.spatialFast);

  /// [MotionTokens.spatialDefault], or instant.
  static SpringSpec spatial(BuildContext context) =>
      _spec(context, MotionTokens.spatialDefault);

  /// [MotionTokens.spatialSlow], or instant.
  static SpringSpec spatialSlow(BuildContext context) =>
      _spec(context, MotionTokens.spatialSlow);

  /// [MotionTokens.effectsFast], or instant.
  static SpringSpec effectsFast(BuildContext context) =>
      _spec(context, MotionTokens.effectsFast);

  /// [MotionTokens.effectsDefault], or instant.
  static SpringSpec effects(BuildContext context) =>
      _spec(context, MotionTokens.effectsDefault);

  /// [MotionTokens.effectsSlow], or instant.
  static SpringSpec effectsSlow(BuildContext context) =>
      _spec(context, MotionTokens.effectsSlow);

  /// Whether motion is reduced in [context].
  static bool reduced(BuildContext context) => MotionScope.reducedOf(context);
}
