// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visible_habits.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The habits the screen lists.

@ProviderFor(visibleHabits)
final visibleHabitsProvider = VisibleHabitsProvider._();

/// The habits the screen lists.

final class VisibleHabitsProvider
    extends $FunctionalProvider<List<Habit>, List<Habit>, List<Habit>>
    with $Provider<List<Habit>> {
  /// The habits the screen lists.
  VisibleHabitsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleHabitsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleHabitsHash();

  @$internal
  @override
  $ProviderElement<List<Habit>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Habit> create(Ref ref) {
    return visibleHabits(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Habit> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Habit>>(value),
    );
  }
}

String _$visibleHabitsHash() => r'9d68bb65194db3426c32dbac3d8ce290521d3b9b';
