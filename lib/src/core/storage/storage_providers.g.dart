// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storage_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The storage the app persists simple values in.

@ProviderFor(keyValueStorage)
final keyValueStorageProvider = KeyValueStorageProvider._();

/// The storage the app persists simple values in.

final class KeyValueStorageProvider
    extends
        $FunctionalProvider<KeyValueStorage, KeyValueStorage, KeyValueStorage>
    with $Provider<KeyValueStorage> {
  /// The storage the app persists simple values in.
  KeyValueStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keyValueStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keyValueStorageHash();

  @$internal
  @override
  $ProviderElement<KeyValueStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeyValueStorage create(Ref ref) {
    return keyValueStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeyValueStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeyValueStorage>(value),
    );
  }
}

String _$keyValueStorageHash() => r'c57560e76b169292ca8a970631124258eec66cfd';
