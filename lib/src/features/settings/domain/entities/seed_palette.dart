/// Color the scheme is generated from. The names are the stored values.
enum SeedPalette {
  /// Blue, the default.
  blue(0xFF0B57D0),

  /// Indigo.
  indigo(0xFF3F51D9),

  /// Teal.
  teal(0xFF00796B),

  /// Violet.
  violet(0xFF6A3DF0),

  /// Rose.
  rose(0xFFC2185B),

  /// Amber.
  amber(0xFFB26A00);

  new(this.argb);

  /// The color as 0xAARRGGBB.
  final int argb;
}
