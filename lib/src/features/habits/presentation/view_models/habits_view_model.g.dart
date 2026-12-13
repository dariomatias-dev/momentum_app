// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The habits, in the order they are listed.
///
/// An intent changes the list at once and writes it behind. Intents about a
/// day act on today unless given another.

@ProviderFor(HabitsViewModel)
final habitsViewModelProvider = HabitsViewModelProvider._();

/// The habits, in the order they are listed.
///
/// An intent changes the list at once and writes it behind. Intents about a
/// day act on today unless given another.
final class HabitsViewModelProvider
    extends $NotifierProvider<HabitsViewModel, List<Habit>> {
  /// The habits, in the order they are listed.
  ///
  /// An intent changes the list at once and writes it behind. Intents about a
  /// day act on today unless given another.
  HabitsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitsViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitsViewModelHash();

  @$internal
  @override
  HabitsViewModel create() => HabitsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Habit> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Habit>>(value),
    );
  }
}

String _$habitsViewModelHash() => r'5560f0804028656247d0559bd23acaa66a2f110a';

/// The habits, in the order they are listed.
///
/// An intent changes the list at once and writes it behind. Intents about a
/// day act on today unless given another.

abstract class _$HabitsViewModel extends $Notifier<List<Habit>> {
  List<Habit> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Habit>, List<Habit>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Habit>, List<Habit>>,
              List<Habit>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
