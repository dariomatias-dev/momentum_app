// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The texts of the language of the device, read each time: there is no
/// widget to take them from.

@ProviderFor(reminderTexts)
final reminderTextsProvider = ReminderTextsProvider._();

/// The texts of the language of the device, read each time: there is no
/// widget to take them from.

final class ReminderTextsProvider
    extends
        $FunctionalProvider<
          AppLocalizations Function(),
          AppLocalizations Function(),
          AppLocalizations Function()
        >
    with $Provider<AppLocalizations Function()> {
  /// The texts of the language of the device, read each time: there is no
  /// widget to take them from.
  ReminderTextsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderTextsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderTextsHash();

  @$internal
  @override
  $ProviderElement<AppLocalizations Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppLocalizations Function() create(Ref ref) {
    return reminderTexts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocalizations Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocalizations Function()>(value),
    );
  }
}

String _$reminderTextsHash() => r'4fb974c6ba22e2089185b69cddea78fdf1d1b3ce';

/// Keeps the scheduled notifications in step with the tasks, the habits and
/// the settings. A burst of changes schedules once.

@ProviderFor(ReminderSync)
final reminderSyncProvider = ReminderSyncProvider._();

/// Keeps the scheduled notifications in step with the tasks, the habits and
/// the settings. A burst of changes schedules once.
final class ReminderSyncProvider extends $NotifierProvider<ReminderSync, void> {
  /// Keeps the scheduled notifications in step with the tasks, the habits and
  /// the settings. A burst of changes schedules once.
  ReminderSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderSyncHash();

  @$internal
  @override
  ReminderSync create() => ReminderSync();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$reminderSyncHash() => r'8be00890b69cc033cdbcd1c7c36d50d5d36cca89';

/// Keeps the scheduled notifications in step with the tasks, the habits and
/// the settings. A burst of changes schedules once.

abstract class _$ReminderSync extends $Notifier<void> {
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
