// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The statistics, derived from the tasks and the habits.

@ProviderFor(statsState)
final statsStateProvider = StatsStateProvider._();

/// The statistics, derived from the tasks and the habits.

final class StatsStateProvider
    extends $FunctionalProvider<StatsState, StatsState, StatsState>
    with $Provider<StatsState> {
  /// The statistics, derived from the tasks and the habits.
  StatsStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statsStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statsStateHash();

  @$internal
  @override
  $ProviderElement<StatsState> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StatsState create(Ref ref) {
    return statsState(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatsState>(value),
    );
  }
}

String _$statsStateHash() => r'966534199a5a1aaccd0f41ec71f578998d64906e';
