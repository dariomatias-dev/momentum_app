import 'package:momentum/src/core/storage/key_value_storage.dart';

/// In-memory [KeyValueStorage].
class FakeKeyValueStorage implements KeyValueStorage {
  /// What is stored.
  final values = <String, String>{};

  @override
  Future<String?> getString(String key) async => values[key];

  @override
  Future<void> setString(String key, String value) async => values[key] = value;

  @override
  Future<void> remove(String key) async => values.remove(key);
}
