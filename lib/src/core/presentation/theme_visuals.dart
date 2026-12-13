import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';

/// The brightness a choice asks of the app.
extension ThemePreferenceVisuals on ThemePreference {
  /// The mode of the Material app.
  ThemeMode get themeMode => switch (this) {
    ThemePreference.system => ThemeMode.system,
    ThemePreference.light => ThemeMode.light,
    ThemePreference.dark => ThemeMode.dark,
  };
}

/// The color of a seed.
extension SeedPaletteVisuals on SeedPalette {
  /// The color the scheme grows from.
  Color get color => Color(argb);
}

/// How a palette style builds the scheme.
extension PaletteStyleVisuals on PaletteStyle {
  /// What the style does, for tooltips and screen readers.
  String description(AppLocalizations l10n) => switch (this) {
    PaletteStyle.fidelity => l10n.styleFidelityDescription,
    PaletteStyle.tonal => l10n.styleTonalDescription,
    PaletteStyle.vibrant => l10n.styleVibrantDescription,
    PaletteStyle.expressive => l10n.styleExpressiveDescription,
  };

  /// The Material variant.
  DynamicSchemeVariant get variant => switch (this) {
    PaletteStyle.fidelity => DynamicSchemeVariant.fidelity,
    PaletteStyle.tonal => DynamicSchemeVariant.tonalSpot,
    PaletteStyle.vibrant => DynamicSchemeVariant.vibrant,
    PaletteStyle.expressive => DynamicSchemeVariant.expressive,
  };
}

/// The colors a habit can take.
abstract final class HabitColors {
  /// The hues offered, chosen to sit well next to the blue of the app.
  static const hues = <double>[220, 200, 175, 150, 95, 45, 25, 350, 300, 265];

  /// The scheme of a [hue].
  static ColorScheme of(double hue, Brightness brightness) =>
      AppTheme.hue(hue, brightness);
}
