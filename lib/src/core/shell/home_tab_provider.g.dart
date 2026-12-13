// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_tab_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The tab being shown.

@ProviderFor(HomeTab)
final homeTabProvider = HomeTabProvider._();

/// The tab being shown.
final class HomeTabProvider
    extends $NotifierProvider<HomeTab, HomeDestination> {
  /// The tab being shown.
  HomeTabProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeTabProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeTabHash();

  @$internal
  @override
  HomeTab create() => HomeTab();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeDestination value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeDestination>(value),
    );
  }
}

String _$homeTabHash() => r'c769cae362f753d6d47777c57e38dc93ab66d134';

/// The tab being shown.

abstract class _$HomeTab extends $Notifier<HomeDestination> {
  HomeDestination build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HomeDestination, HomeDestination>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeDestination, HomeDestination>,
              HomeDestination,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
