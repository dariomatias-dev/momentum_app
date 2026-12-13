// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The day, derived from the tasks, the habits and the settings.

@ProviderFor(todayState)
final todayStateProvider = TodayStateProvider._();

/// The day, derived from the tasks, the habits and the settings.

final class TodayStateProvider
    extends $FunctionalProvider<TodayState, TodayState, TodayState>
    with $Provider<TodayState> {
  /// The day, derived from the tasks, the habits and the settings.
  TodayStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayStateHash();

  @$internal
  @override
  $ProviderElement<TodayState> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TodayState create(Ref ref) {
    return todayState(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodayState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodayState>(value),
    );
  }
}

String _$todayStateHash() => r'845ae10ffd4e9e04224b7b00ec3ee500599e8444';
