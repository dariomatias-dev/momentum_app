// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_editor_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The draft behind the habit editor: of [original], or of a new habit.

@ProviderFor(HabitEditorViewModel)
final habitEditorViewModelProvider = HabitEditorViewModelFamily._();

/// The draft behind the habit editor: of [original], or of a new habit.
final class HabitEditorViewModelProvider
    extends $NotifierProvider<HabitEditorViewModel, HabitDraft> {
  /// The draft behind the habit editor: of [original], or of a new habit.
  HabitEditorViewModelProvider._({
    required HabitEditorViewModelFamily super.from,
    required Habit? super.argument,
  }) : super(
         retry: null,
         name: r'habitEditorViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$habitEditorViewModelHash();

  @override
  String toString() {
    return r'habitEditorViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HabitEditorViewModel create() => HabitEditorViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HabitDraft value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HabitDraft>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HabitEditorViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$habitEditorViewModelHash() =>
    r'586755288634080c5d87d8b8181be59ffde6d27c';

/// The draft behind the habit editor: of [original], or of a new habit.

final class HabitEditorViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          HabitEditorViewModel,
          HabitDraft,
          HabitDraft,
          HabitDraft,
          Habit?
        > {
  HabitEditorViewModelFamily._()
    : super(
        retry: null,
        name: r'habitEditorViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft behind the habit editor: of [original], or of a new habit.

  HabitEditorViewModelProvider call(Habit? original) =>
      HabitEditorViewModelProvider._(argument: original, from: this);

  @override
  String toString() => r'habitEditorViewModelProvider';
}

/// The draft behind the habit editor: of [original], or of a new habit.

abstract class _$HabitEditorViewModel extends $Notifier<HabitDraft> {
  late final _$args = ref.$arg as Habit?;
  Habit? get original => _$args;

  HabitDraft build(Habit? original);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HabitDraft, HabitDraft>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HabitDraft, HabitDraft>,
              HabitDraft,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
