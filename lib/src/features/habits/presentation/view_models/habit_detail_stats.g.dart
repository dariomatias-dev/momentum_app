// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_detail_stats.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The numbers of the habit with [id], or null when there is none. Computed
/// again only when that habit or the day changes.

@ProviderFor(habitDetailStats)
final habitDetailStatsProvider = HabitDetailStatsFamily._();

/// The numbers of the habit with [id], or null when there is none. Computed
/// again only when that habit or the day changes.

final class HabitDetailStatsProvider
    extends
        $FunctionalProvider<
          HabitDetailStats?,
          HabitDetailStats?,
          HabitDetailStats?
        >
    with $Provider<HabitDetailStats?> {
  /// The numbers of the habit with [id], or null when there is none. Computed
  /// again only when that habit or the day changes.
  HabitDetailStatsProvider._({
    required HabitDetailStatsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'habitDetailStatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$habitDetailStatsHash();

  @override
  String toString() {
    return r'habitDetailStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<HabitDetailStats?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HabitDetailStats? create(Ref ref) {
    final argument = this.argument as String;
    return habitDetailStats(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HabitDetailStats? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HabitDetailStats?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HabitDetailStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$habitDetailStatsHash() => r'182b820c2e4d83e051f0b6ed8d0740cd5eb45948';

/// The numbers of the habit with [id], or null when there is none. Computed
/// again only when that habit or the day changes.

final class HabitDetailStatsFamily extends $Family
    with $FunctionalFamilyOverride<HabitDetailStats?, String> {
  HabitDetailStatsFamily._()
    : super(
        retry: null,
        name: r'habitDetailStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The numbers of the habit with [id], or null when there is none. Computed
  /// again only when that habit or the day changes.

  HabitDetailStatsProvider call(String id) =>
      HabitDetailStatsProvider._(argument: id, from: this);

  @override
  String toString() => r'habitDetailStatsProvider';
}
