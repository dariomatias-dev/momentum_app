/// Simple key and value persistence.
abstract interface class KeyValueStorage {
  /// The string stored under [key], or null without one.
  Future<String?> getString(String key);

  /// Stores [value] under [key].
  Future<void> setString(String key, String value);

  /// Removes what is stored under [key].
  Future<void> remove(String key);
}
