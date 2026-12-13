// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_file_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The file dialogs of the system.

@ProviderFor(deviceFileService)
final deviceFileServiceProvider = DeviceFileServiceProvider._();

/// The file dialogs of the system.

final class DeviceFileServiceProvider
    extends
        $FunctionalProvider<
          DeviceFileService,
          DeviceFileService,
          DeviceFileService
        >
    with $Provider<DeviceFileService> {
  /// The file dialogs of the system.
  DeviceFileServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceFileServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceFileServiceHash();

  @$internal
  @override
  $ProviderElement<DeviceFileService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeviceFileService create(Ref ref) {
    return deviceFileService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceFileService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceFileService>(value),
    );
  }
}

String _$deviceFileServiceHash() => r'f8011eaa684b14d8e266f67b94d02f357754bdb9';
