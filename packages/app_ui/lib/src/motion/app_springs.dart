import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

/// A [Curve] driven by a damped spring simulation.
///
/// Flutter's Material library does not expose the Material 3 Expressive
/// motion scheme, so the app defines its own spring tokens. The stiffness and
/// damping pairs in [MotionTokens] are inspired by the expressive scheme, not
/// official Material values.
class SpringCurve extends Curve {
  /// A spring of unit mass with the given [stiffness] and [dampingRatio].
  new({required double stiffness, required double dampingRatio})
    : _spring = SpringDescription.withDampingRatio(
        mass: 1,
        stiffness: stiffness,
        ratio: dampingRatio,
      ),
      settleSeconds = _settleTime(stiffness, dampingRatio);

  final SpringDescription _spring;

  /// Seconds the spring takes to settle within 0.5% of its target.
  final double settleSeconds;

  late final SpringSimulation _simulation = SpringSimulation(_spring, 0, 1, 0);

  /// [settleSeconds] as a duration, for implicit animations.
  Duration get duration =>
      Duration(microseconds: (settleSeconds * 1e6).round());

  static double _settleTime(double stiffness, double ratio) {
    final omega = math.sqrt(stiffness);
    // -ln(0.005) ≈ 5.3. Critically damped springs need a little extra time.
    final decay = ratio >= 1 ? omega * 0.75 : ratio * omega;
    // Settle to 0.5%: the tail beyond that is invisible but kept frames
    // ticking and made chained animations feel late.
    return (5.3 / decay).clamp(0.12, 1.0);
  }

  @override
  double transformInternal(double t) => _simulation.x(t * settleSeconds);
}

/// A spring paired with its natural duration, ready for implicit animations.
@immutable
class SpringSpec {
  /// Pairs [curve] with the [duration] to run it over.
  const new(this.curve, this.duration);

  /// The easing of the animation.
  final Curve curve;

  /// How long the animation runs.
  final Duration duration;

  /// No animation: the change applies at once.
  static const instant = SpringSpec(Curves.linear, Duration.zero);
}

/// Spring tokens.
///
/// *Spatial* springs may overshoot (position, size, shape); *effects* springs
/// never do (color, opacity).
abstract final class MotionTokens {
  // Tuned for a calm, premium feel: a hint of overshoot on spatial moves
  // (damping 0.78–0.88) instead of a visible wobble.

  /// Small, quick moves: presses, toggles.
  static final SpringCurve spatialFast = SpringCurve(
    stiffness: 900,
    dampingRatio: 0.78,
  );

  /// Default for position, size and shape.
  static final SpringCurve spatialDefault = SpringCurve(
    stiffness: 420,
    dampingRatio: 0.84,
  );

  /// Large moves across the screen.
  static final SpringCurve spatialSlow = SpringCurve(
    stiffness: 220,
    dampingRatio: 0.88,
  );

  /// Quick color and opacity changes.
  static final SpringCurve effectsFast = SpringCurve(
    stiffness: 3800,
    dampingRatio: 1,
  );

  /// Default for color and opacity.
  static final SpringCurve effectsDefault = SpringCurve(
    stiffness: 1600,
    dampingRatio: 1,
  );

  /// Slow color and opacity changes, such as counting numbers.
  static final SpringCurve effectsSlow = SpringCurve(
    stiffness: 800,
    dampingRatio: 1,
  );
}
