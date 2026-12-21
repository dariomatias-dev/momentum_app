// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'midnight_ticker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The current day, changing at midnight while something shows it.

@ProviderFor(currentDay)
final currentDayProvider = CurrentDayProvider._();

/// The current day, changing at midnight while something shows it.

final class CurrentDayProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// The current day, changing at midnight while something shows it.
  CurrentDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentDayHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return currentDay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$currentDayHash() => r'ff3439afff2efd0bb88e1761372159af112c5fca';

/// The current hour, changing on the hour while something shows it, for
/// what depends on the time of day.

@ProviderFor(currentHour)
final currentHourProvider = CurrentHourProvider._();

/// The current hour, changing on the hour while something shows it, for
/// what depends on the time of day.

final class CurrentHourProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// The current hour, changing on the hour while something shows it, for
  /// what depends on the time of day.
  CurrentHourProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentHourProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentHourHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return currentHour(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$currentHourHash() => r'cacd87cac6af09c9b897cc386364b7e9250e47fd';
