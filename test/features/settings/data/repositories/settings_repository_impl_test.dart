import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/settings/data/providers/settings_data_providers.dart';
import 'package:momentum/src/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';

import '../../../../helpers/fake_error_reporter.dart';
import '../../../../helpers/fake_key_value_storage.dart';

void main() {
  const key = 'momentum.v2.settings';
  late FakeKeyValueStorage storage;
  late FakeErrorReporter reporter;
  late SettingsRepositoryImpl repository;

  setUp(() {
    storage = FakeKeyValueStorage();
    reporter = FakeErrorReporter();
    repository = SettingsRepositoryImpl(storage, reporter);
  });

  test('gives the defaults when nothing is stored', () async {
    expect(await repository.load(), const AppSettings());
    expect(reporter.reports, isEmpty);
  });

  test('stores and reads every setting', () async {
    final json = File('test/fixtures/v1/settings_full.json').readAsStringSync();
    final settings = AppSettings.fromJson(
      jsonDecode(json) as Map<String, Object?>,
    );

    await repository.save(settings);

    expect(storage.values.keys, [key]);
    expect(await repository.load(), settings);
  });

  for (final broken in ['{not json', '[1]', '{"haptics": "yes"}']) {
    test('reports $broken and gives the defaults', () async {
      storage.values[key] = broken;

      expect(await repository.load(), const AppSettings());
      expect(reporter.reports.single.context, 'Reading settings');
    });
  }

  test('the app keeps the settings in its storage', () {
    final container = ProviderContainer(
      overrides: [keyValueStorageProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);

    expect(
      container.read(settingsRepositoryProvider),
      isA<SettingsRepositoryImpl>(),
    );
  });
}
