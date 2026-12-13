import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';

void main() {
  test('brightness, seed and style map to Material', () {
    expect(ThemePreference.values.map((value) => value.themeMode), [
      ThemeMode.system,
      ThemeMode.light,
      ThemeMode.dark,
    ]);
    expect(SeedPalette.blue.color, const Color(0xFF0B57D0));
    expect(PaletteStyle.values.map((style) => style.variant), [
      DynamicSchemeVariant.fidelity,
      DynamicSchemeVariant.tonalSpot,
      DynamicSchemeVariant.vibrant,
      DynamicSchemeVariant.expressive,
    ]);
  });

  test('each style is described', () {
    final l10n = lookupAppLocalizations(const Locale('pt'));

    expect(PaletteStyle.values.map((style) => style.description(l10n)), [
      'Fiel à cor escolhida',
      'Tons suaves e equilibrados',
      'Cores mais saturadas',
      'Mistura de matizes, mais ousada',
    ]);
  });

  test('each habit hue has a scheme for each brightness', () {
    for (final hue in HabitColors.hues) {
      for (final brightness in Brightness.values) {
        expect(HabitColors.of(hue, brightness).brightness, brightness);
      }
    }
  });
}
