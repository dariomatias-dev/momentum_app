// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_colors_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The colors of the platform.

@ProviderFor(systemColors)
final systemColorsProvider = SystemColorsProvider._();

/// The colors of the platform.

final class SystemColorsProvider
    extends $FunctionalProvider<SystemColors, SystemColors, SystemColors>
    with $Provider<SystemColors> {
  /// The colors of the platform.
  SystemColorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'systemColorsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$systemColorsHash();

  @$internal
  @override
  $ProviderElement<SystemColors> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SystemColors create(Ref ref) {
    return systemColors(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SystemColors value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SystemColors>(value),
    );
  }
}

String _$systemColorsHash() => r'2994afbb27ed7e522d5f492496298570cef93d68';

/// The accent of the system, read once before the first frame so the colors
/// don't change in front of the user.

@ProviderFor(SystemAccent)
final systemAccentProvider = SystemAccentProvider._();

/// The accent of the system, read once before the first frame so the colors
/// don't change in front of the user.
final class SystemAccentProvider
    extends $NotifierProvider<SystemAccent, Color?> {
  /// The accent of the system, read once before the first frame so the colors
  /// don't change in front of the user.
  SystemAccentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'systemAccentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$systemAccentHash();

  @$internal
  @override
  SystemAccent create() => SystemAccent();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Color? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Color?>(value),
    );
  }
}

String _$systemAccentHash() => r'cdc2f580d4124c9c85b82e22bd5ee3db4cee33ee';

/// The accent of the system, read once before the first frame so the colors
/// don't change in front of the user.

abstract class _$SystemAccent extends $Notifier<Color?> {
  Color? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Color?, Color?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Color?, Color?>,
              Color?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
