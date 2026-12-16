// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The permission to send notifications.

@ProviderFor(notificationPermissionService)
final notificationPermissionServiceProvider =
    NotificationPermissionServiceProvider._();

/// The permission to send notifications.

final class NotificationPermissionServiceProvider
    extends
        $FunctionalProvider<
          NotificationPermissionService,
          NotificationPermissionService,
          NotificationPermissionService
        >
    with $Provider<NotificationPermissionService> {
  /// The permission to send notifications.
  NotificationPermissionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionServiceHash();

  @$internal
  @override
  $ProviderElement<NotificationPermissionService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationPermissionService create(Ref ref) {
    return notificationPermissionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationPermissionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationPermissionService>(
        value,
      ),
    );
  }
}

String _$notificationPermissionServiceHash() =>
    r'2f8f5cdbd5cacad4b20a81e44c42b1a225180437';
