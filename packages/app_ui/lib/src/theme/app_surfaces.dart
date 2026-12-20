import 'package:material_ui/material_ui.dart';

/// Layered surfaces: a soft canvas with crisp cards that stand out by
/// contrast rather than shadow.
extension AppSurfaces on ColorScheme {
  /// Whether this is a light scheme.
  bool get isLight => brightness == Brightness.light;

  /// Screen background.
  Color get canvas => isLight ? surfaceContainerLow : surface;

  /// Primary content containers: cards, list groups, sheets.
  Color get card => isLight ? surfaceContainerLowest : surfaceContainer;

  /// Recessed fills inside cards: inputs, tracks, chips.
  Color get recessed => isLight ? surfaceContainer : surfaceContainerHighest;
}
