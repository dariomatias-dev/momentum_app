// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_maintenance_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What acts on the whole of the data: backups, example data and erasing.
/// The settings are left alone by all of them.

@ProviderFor(DataMaintenanceViewModel)
final dataMaintenanceViewModelProvider = DataMaintenanceViewModelProvider._();

/// What acts on the whole of the data: backups, example data and erasing.
/// The settings are left alone by all of them.
final class DataMaintenanceViewModelProvider
    extends $NotifierProvider<DataMaintenanceViewModel, void> {
  /// What acts on the whole of the data: backups, example data and erasing.
  /// The settings are left alone by all of them.
  DataMaintenanceViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataMaintenanceViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataMaintenanceViewModelHash();

  @$internal
  @override
  DataMaintenanceViewModel create() => DataMaintenanceViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$dataMaintenanceViewModelHash() =>
    r'89cae3e5bd94d1c6a76d2d9cf2b9f55aace1b9dd';

/// What acts on the whole of the data: backups, example data and erasing.
/// The settings are left alone by all of them.

abstract class _$DataMaintenanceViewModel extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
