// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_permission_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The last known notification permission, read again when it matters.

@ProviderFor(NotificationPermissionViewModel)
final notificationPermissionViewModelProvider =
    NotificationPermissionViewModelProvider._();

/// The last known notification permission, read again when it matters.
final class NotificationPermissionViewModelProvider
    extends
        $NotifierProvider<
          NotificationPermissionViewModel,
          NotificationPermissionStatus
        > {
  /// The last known notification permission, read again when it matters.
  NotificationPermissionViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionViewModelHash();

  @$internal
  @override
  NotificationPermissionViewModel create() => NotificationPermissionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationPermissionStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationPermissionStatus>(value),
    );
  }
}

String _$notificationPermissionViewModelHash() =>
    r'ea2dd3657ff3f749703293b6d53fcd402758f9da';

/// The last known notification permission, read again when it matters.

abstract class _$NotificationPermissionViewModel
    extends $Notifier<NotificationPermissionStatus> {
  NotificationPermissionStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<NotificationPermissionStatus, NotificationPermissionStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                NotificationPermissionStatus,
                NotificationPermissionStatus
              >,
              NotificationPermissionStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
