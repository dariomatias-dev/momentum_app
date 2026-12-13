import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/settings/data/providers/settings_data_providers.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import '../../../../helpers/fake_key_value_storage.dart';

void main() {
  late FakeKeyValueStorage storage;
  late ProviderContainer container;
  late SettingsViewModel settings;

  setUp(() {
    storage = FakeKeyValueStorage();
    container = ProviderContainer(
      overrides: [keyValueStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);
    settings = container.read(settingsViewModelProvider.notifier);
  });

  AppSettings state() => container.read(settingsViewModelProvider);

  Future<AppSettings> stored() async {
    await settings.flush();
    return await container.read(settingsRepositoryProvider).load();
  }

  test('every setter applies at once and is stored', () async {
    settings
      ..setThemeMode(ThemePreference.dark)
      ..setSeed(SeedPalette.rose)
      ..setPaletteStyle(PaletteStyle.expressive)
      ..setUseDynamicColor(value: true)
      ..setReduceMotion(value: true)
      ..setHaptics(value: false)
      ..setNotifications(value: true)
      ..setWeeklySummary(value: false)
      ..markAchievementsSeen(['first'])
      ..markAchievementsSeen(['streak7', 'first'])
      ..dismissSummary('2026-12-07')
      ..dismissPlan('2026-12-08');

    const expected = AppSettings(
      themeMode: ThemePreference.dark,
      seed: SeedPalette.rose,
      paletteStyle: PaletteStyle.expressive,
      useDynamicColor: true,
      reduceMotion: true,
      haptics: false,
      notifications: true,
      weeklySummary: false,
      seenAchievements: {'first', 'streak7'},
      dismissedSummary: '2026-12-07',
      dismissedPlan: '2026-12-08',
    );
    expect(state(), expected);
    expect(await stored(), expected);
  });

  test('load reads the stored settings', () async {
    settings.setThemeMode(ThemePreference.light);
    await settings.flush();
    final next = ProviderContainer(
      overrides: [keyValueStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(next.dispose);

    await next.read(settingsViewModelProvider.notifier).load();

    expect(
      next.read(settingsViewModelProvider).themeMode,
      ThemePreference.light,
    );
  });

  test('setting the current value writes nothing', () async {
    settings.setHaptics(value: true);
    await settings.flush();

    expect(storage.values, isEmpty);
  });
}
