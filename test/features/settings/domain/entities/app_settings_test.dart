import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';

void main() {
  for (final name in ['settings', 'settings_full']) {
    test('the stored $name are written back unchanged', () {
      final source = File('test/fixtures/v1/$name.json').readAsStringSync();
      final settings = AppSettings.fromJson(
        jsonDecode(source) as Map<String, Object?>,
      );

      expect(jsonEncode(settings.toJson()), source);
    });
  }

  test('missing or unknown values take the defaults', () {
    expect(AppSettings.fromJson({}), const AppSettings());
    expect(
      AppSettings.fromJson({
        'themeMode': 'sepia',
        'seed': 'gold',
        'paletteStyle': 'neon',
      }),
      const AppSettings(),
    );
  });

  test('a new install follows the system with the blue fidelity palette', () {
    const settings = AppSettings();

    expect(settings.themeMode, ThemePreference.system);
    expect(settings.seed, SeedPalette.blue);
    expect(settings.seed.argb, 0xFF0B57D0);
    expect(settings.paletteStyle, PaletteStyle.fidelity);
    expect(settings.haptics, isTrue);
    expect(settings.weeklySummary, isTrue);
    expect(settings.notifications, isFalse);
  });

  test('achievements are stored in order', () {
    const settings = AppSettings(seenAchievements: {'b', 'a'});

    expect(settings.toJson()['seenAchievements'], ['a', 'b']);
  });
}
