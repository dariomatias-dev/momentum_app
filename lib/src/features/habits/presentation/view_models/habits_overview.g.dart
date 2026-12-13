// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_overview.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Computed once per change and shared by the summary and every card.

@ProviderFor(habitsOverview)
final habitsOverviewProvider = HabitsOverviewProvider._();

/// Computed once per change and shared by the summary and every card.

final class HabitsOverviewProvider
    extends $FunctionalProvider<HabitsOverview, HabitsOverview, HabitsOverview>
    with $Provider<HabitsOverview> {
  /// Computed once per change and shared by the summary and every card.
  HabitsOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitsOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitsOverviewHash();

  @$internal
  @override
  $ProviderElement<HabitsOverview> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HabitsOverview create(Ref ref) {
    return habitsOverview(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HabitsOverview value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HabitsOverview>(value),
    );
  }
}

String _$habitsOverviewHash() => r'd42b8b6243004a91704108068d3847def80c9d5f';
