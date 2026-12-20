/// Material 3 window size classes.
enum WindowClass {
  /// Phones in portrait (< 600).
  compact,

  /// Small tablets, phones in landscape (600–839).
  medium,

  /// Tablets in landscape, open foldables, desktops (>= 840).
  expanded;

  /// The class of a window [width] wide.
  static WindowClass of(double width) => width >= AppBreakpoints.expanded
      ? expanded
      : width >= AppBreakpoints.medium
      ? medium
      : compact;

  /// Whether this is the phone-portrait class.
  bool get isCompact => this == compact;
}

/// Width thresholds of the adaptive layout, in logical pixels.
abstract final class AppBreakpoints {
  /// Start of the medium window class.
  static const medium = 600.0;

  /// Start of the expanded window class.
  static const expanded = 840.0;

  /// Comfortable reading width for a single column of content.
  static const readable = 720.0;

  /// Width at which a screen splits its content into two columns, which takes
  /// in open foldables.
  static const double twoColumns = expanded;

  /// Widest a multi-column screen grows before centering.
  static const page = 1200.0;
}
