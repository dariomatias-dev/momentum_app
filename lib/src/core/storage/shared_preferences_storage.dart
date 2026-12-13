import 'package:momentum/src/core/storage/key_value_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [KeyValueStorage] on the preferences of the platform.
class SharedPreferencesStorage implements KeyValueStorage {
  /// Stores in [preferences].
  const new(this.preferences);

  /// The platform preferences.
  final SharedPreferencesAsync preferences;

  @override
  Future<String?> getString(String key) => preferences.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      preferences.setString(key, value);

  @override
  Future<void> remove(String key) => preferences.remove(key);
}
