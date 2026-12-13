import 'package:momentum/src/core/storage/key_value_storage.dart';
import 'package:momentum/src/core/storage/shared_preferences_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'storage_providers.g.dart';

/// The storage the app persists simple values in.
@Riverpod(keepAlive: true)
KeyValueStorage keyValueStorage(Ref ref) =>
    SharedPreferencesStorage(SharedPreferencesAsync());
