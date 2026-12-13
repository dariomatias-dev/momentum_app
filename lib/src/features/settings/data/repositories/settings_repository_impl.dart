import 'dart:convert';

import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/core/storage/key_value_storage.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/domain/repositories/settings_repository.dart';

/// [SettingsRepository] keeping the settings as one JSON document.
class SettingsRepositoryImpl implements SettingsRepository {
  /// Keeps the settings in [storage].
  const new(this.storage, this.reporter);

  /// Where the document is stored.
  static const key = 'momentum.v2.settings';

  /// The key and value storage.
  final KeyValueStorage storage;

  /// Where an unreadable document is reported.
  final ErrorReporter reporter;

  @override
  Future<AppSettings> load() async {
    // A broken document must not keep the app from opening.
    try {
      final stored = await storage.getString(key);
      if (stored == null) return const AppSettings();
      return AppSettings.fromJson(jsonDecode(stored) as Map<String, Object?>);
    } on Object catch (error, stackTrace) {
      reporter.report(error, stackTrace, context: 'Reading settings');
      return const AppSettings();
    }
  }

  @override
  Future<void> save(AppSettings settings) =>
      storage.setString(key, jsonEncode(settings.toJson()));
}
