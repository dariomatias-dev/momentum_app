import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/utils/write_queue.dart';
import 'package:momentum/src/features/settings/data/providers/settings_data_providers.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_view_model.g.dart';

/// The settings. A change applies at once and is written behind.
@Riverpod(keepAlive: true)
class SettingsViewModel extends _$SettingsViewModel {
  late final _writes = WriteQueue(ref.read(errorReporterProvider));

  @override
  AppSettings build() => const AppSettings();

  /// Reads the stored settings.
  Future<void> load() async {
    state = await ref.read(settingsRepositoryProvider).load();
  }

  /// Completes when everything changed so far has been written.
  @visibleForTesting
  Future<void> flush() => _writes.done;

  /// Chooses light, dark or the system brightness.
  void setThemeMode(ThemePreference mode) =>
      _save(state.copyWith(themeMode: mode));

  /// Chooses the color the palette grows from.
  void setSeed(SeedPalette seed) => _save(state.copyWith(seed: seed));

  /// Chooses how the palette is derived.
  void setPaletteStyle(PaletteStyle style) =>
      _save(state.copyWith(paletteStyle: style));

  /// Takes the colors of the system, or not.
  void setUseDynamicColor({required bool value}) =>
      _save(state.copyWith(useDynamicColor: value));

  /// Tones animations down, or not.
  void setReduceMotion({required bool value}) =>
      _save(state.copyWith(reduceMotion: value));

  /// Turns vibration feedback on or off.
  void setHaptics({required bool value}) =>
      _save(state.copyWith(haptics: value));

  /// Turns reminders on or off.
  void setNotifications({required bool value}) =>
      _save(state.copyWith(notifications: value));

  /// Turns the weekly summary on or off.
  void setWeeklySummary({required bool value}) =>
      _save(state.copyWith(weeklySummary: value));

  /// Remembers that the achievements with [ids] were celebrated.
  void markAchievementsSeen(Iterable<String> ids) => _save(
    state.copyWith(seenAchievements: {...state.seenAchievements, ...ids}),
  );

  /// Closes the week summary of [key].
  void dismissSummary(String key) =>
      _save(state.copyWith(dismissedSummary: key));

  /// Closes the offer to plan tomorrow made on the day [key].
  void dismissPlan(String key) => _save(state.copyWith(dismissedPlan: key));

  void _save(AppSettings next) {
    if (next == state) return;
    state = next;
    final repository = ref.read(settingsRepositoryProvider);
    _writes.add(() => repository.save(next), context: 'Saving settings');
  }
}
