import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/storage/shared_preferences_storage.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../../helpers/fake_key_value_storage.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  for (final (name, create) in [
    ('preferences', () => SharedPreferencesStorage(SharedPreferencesAsync())),
    ('fake', FakeKeyValueStorage.new),
  ]) {
    test('$name storage writes, reads and removes', () async {
      final storage = create();

      expect(await storage.getString('key'), isNull);
      await storage.setString('key', 'value');
      expect(await storage.getString('key'), 'value');
      await storage.remove('key');
      expect(await storage.getString('key'), isNull);
    });
  }

  test('the app stores in the platform preferences', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(
      container.read(keyValueStorageProvider),
      isA<SharedPreferencesStorage>(),
    );
  });
}
