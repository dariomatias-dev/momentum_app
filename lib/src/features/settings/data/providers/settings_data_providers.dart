import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:momentum/src/features/settings/domain/repositories/settings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_data_providers.g.dart';

/// Where the app keeps its settings.
@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) => SettingsRepositoryImpl(
  ref.watch(keyValueStorageProvider),
  ref.watch(errorReporterProvider),
);
