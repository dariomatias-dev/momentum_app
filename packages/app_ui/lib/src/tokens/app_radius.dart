/// Material 3 Expressive corner scale, in logical pixels.
///
/// Components take the role the spec gives them; a value off this scale
/// needs a documented reason.
abstract final class AppRadius {
  /// Square corners.
  static const none = 0.0;

  /// Tooltips, snackbars, inner corners of connected groups.
  static const extraSmall = 4.0;

  /// Chips, tags, small inline containers.
  static const small = 8.0;

  /// Text fields, pressed buttons, small cards.
  static const medium = 12.0;

  /// FABs, cards inside sheets, drag targets.
  static const large = 16.0;

  /// Content cards and grouped lists.
  static const largeIncreased = 20.0;

  /// Sheets, dialogs, hero surfaces, the navigation bar.
  static const extraLarge = 28.0;

  /// Larger hero surfaces.
  static const extraLargeIncreased = 32.0;

  /// The largest rounded surfaces.
  static const extraExtraLarge = 48.0;

  /// Pill: badges, status capsules, progress tracks.
  static const full = 999.0;

  /// Inner corners of segmented lists and button groups.
  static const double inner = extraSmall;
}
