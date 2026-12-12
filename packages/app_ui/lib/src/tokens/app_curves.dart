import 'package:flutter/animation.dart';

/// Easing curves of time-based animations.
///
/// Spring motion uses the springs in the motion tokens; these cover what is
/// not a spring.
abstract final class AppCurves {
  /// Default for things entering or settling.
  static const Curve standard = Curves.easeOutCubic;

  /// Press feedback.
  static const Curve press = Curves.easeOut;

  /// Things leaving the screen.
  static const Curve exit = Curves.easeIn;

  /// Movement between two resting states.
  static const Curve inOut = Curves.easeInOutCubic;

  /// Constant speed: loops and instant changes.
  static const Curve linear = Curves.linear;
}
