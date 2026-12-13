import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';

part 'app_settings.freezed.dart';

/// What the user chose, and what was already shown to them.
@freezed
abstract class AppSettings with _$AppSettings {
  /// Settings, with the defaults of a new install.
  const factory({
    @Default(ThemePreference.system) ThemePreference themeMode,
    @Default(SeedPalette.blue) SeedPalette seed,
    @Default(PaletteStyle.fidelity) PaletteStyle paletteStyle,

    /// Whether the colors of the system replace [seed].
    @Default(false) bool useDynamicColor,
    @Default(false) bool reduceMotion,
    @Default(true) bool haptics,
    @Default(false) bool notifications,
    @Default(true) bool weeklySummary,

    /// Ids of the achievements already celebrated.
    @Default(<String>{}) Set<String> seenAchievements,

    /// Date key of the week summary the user closed.
    String? dismissedSummary,

    /// Date key of the day the plan suggestion was closed.
    String? dismissedPlan,
  }) = _AppSettings;

  const new _();

  /// Reads the stored form; unknown values fall back to the defaults.
  // A block body keeps freezed from generating its own serialization.
  factory fromJson(Map<String, Object?> json) {
    bool flag(String key, {required bool orElse}) =>
        json[key] as bool? ?? orElse;
    const defaults = AppSettings();
    return AppSettings(
      themeMode:
          ThemePreference.values.asNameMap()[json['themeMode']] ??
          defaults.themeMode,
      seed: SeedPalette.values.asNameMap()[json['seed']] ?? defaults.seed,
      paletteStyle:
          PaletteStyle.values.asNameMap()[json['paletteStyle']] ??
          defaults.paletteStyle,
      useDynamicColor: flag(
        'useDynamicColor',
        orElse: defaults.useDynamicColor,
      ),
      reduceMotion: flag('reduceMotion', orElse: defaults.reduceMotion),
      haptics: flag('haptics', orElse: defaults.haptics),
      notifications: flag('notifications', orElse: defaults.notifications),
      weeklySummary: flag('weeklySummary', orElse: defaults.weeklySummary),
      seenAchievements: {
        ...(json['seenAchievements'] as List<Object?>? ?? const [])
            .cast<String>(),
      },
      dismissedSummary: json['dismissedSummary'] as String?,
      dismissedPlan: json['dismissedPlan'] as String?,
    );
  }

  /// The stored form.
  Map<String, Object?> toJson() => {
    'themeMode': themeMode.name,
    'seed': seed.name,
    'paletteStyle': paletteStyle.name,
    'useDynamicColor': useDynamicColor,
    'reduceMotion': reduceMotion,
    'haptics': haptics,
    'notifications': notifications,
    'weeklySummary': weeklySummary,
    'seenAchievements': seenAchievements.toList()..sort(),
    'dismissedSummary': dismissedSummary,
    'dismissedPlan': dismissedPlan,
  };
}
