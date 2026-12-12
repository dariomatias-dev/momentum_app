/// Durations of time-based animations and transient UI.
///
/// Spring motion carries its own duration; these cover what is not a spring.
abstract final class AppDurations {
  /// 35 ms. Delay between consecutive items of a staggered entrance.
  static const staggerStep = Duration(milliseconds: 35);

  /// 60 ms. Shrink of a pressed control.
  static const press = Duration(milliseconds: 60);

  /// 120 ms. Transition used when animations are reduced.
  static const reduced = Duration(milliseconds: 120);

  /// 220 ms. Release of a pressed control.
  static const release = Duration(milliseconds: 220);

  /// 320 ms. Default fade and slide transitions.
  static const standard = Duration(milliseconds: 320);

  /// 650 ms. One shape of the loading indicator's morph cycle.
  static const morphStep = Duration(milliseconds: 650);

  /// 650 ms. One-shot celebration effects.
  static const burst = Duration(milliseconds: 650);

  /// 1100 ms. Entrance of charts.
  static const chartEntrance = Duration(milliseconds: 1100);

  /// 1600 ms. One cycle of looping effects and indeterminate progress.
  static const loop = Duration(milliseconds: 1600);

  /// 2500 ms. Toast without an action.
  static const toastShort = Duration(milliseconds: 2500);

  /// 4 s. Toast with an action, giving time to reach it.
  static const toastLong = Duration(seconds: 4);

  /// 24 s. One full turn of a slowly rotating shape.
  static const shapeRotation = Duration(seconds: 24);
}
