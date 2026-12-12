/// Elevation levels, in logical pixels.
abstract final class AppElevations {
  /// Flat surfaces: layering comes from color, not shadow.
  static const none = 0.0;

  /// A pressed FAB, which sinks below its resting level.
  static const pressed = 1.0;

  /// Resting raised surfaces: the FAB.
  static const low = 2.0;

  /// Expanded FAB menu items.
  static const raised = 3.0;

  /// Items lifted while being dragged.
  static const overlay = 6.0;
}
