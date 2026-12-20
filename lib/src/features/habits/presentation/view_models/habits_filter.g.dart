// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The filter chosen on the habits screen.

@ProviderFor(HabitsFiltering)
final habitsFilteringProvider = HabitsFilteringProvider._();

/// The filter chosen on the habits screen.
final class HabitsFilteringProvider
    extends $NotifierProvider<HabitsFiltering, HabitsFilter> {
  /// The filter chosen on the habits screen.
  HabitsFilteringProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitsFilteringProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitsFilteringHash();

  @$internal
  @override
  HabitsFiltering create() => HabitsFiltering();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HabitsFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HabitsFilter>(value),
    );
  }
}

String _$habitsFilteringHash() => r'2eb4557e5c539acb65da45105072e7eb6ee29adb';

/// The filter chosen on the habits screen.

abstract class _$HabitsFiltering extends $Notifier<HabitsFilter> {
  HabitsFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HabitsFilter, HabitsFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HabitsFilter, HabitsFilter>,
              HabitsFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
