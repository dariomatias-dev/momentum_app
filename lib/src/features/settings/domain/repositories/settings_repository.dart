import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';

/// Where the settings are kept.
abstract interface class SettingsRepository {
  /// The stored settings, or the defaults without any.
  Future<AppSettings> load();

  /// Stores [settings].
  Future<void> save(AppSettings settings);
}
