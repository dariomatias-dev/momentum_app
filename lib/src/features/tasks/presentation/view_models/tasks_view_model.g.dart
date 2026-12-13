// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The tasks, newest first.
///
/// An intent changes the list at once and writes it behind, so the interface
/// never waits for the database.

@ProviderFor(TasksViewModel)
final tasksViewModelProvider = TasksViewModelProvider._();

/// The tasks, newest first.
///
/// An intent changes the list at once and writes it behind, so the interface
/// never waits for the database.
final class TasksViewModelProvider
    extends $NotifierProvider<TasksViewModel, List<Task>> {
  /// The tasks, newest first.
  ///
  /// An intent changes the list at once and writes it behind, so the interface
  /// never waits for the database.
  TasksViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tasksViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tasksViewModelHash();

  @$internal
  @override
  TasksViewModel create() => TasksViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Task> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Task>>(value),
    );
  }
}

String _$tasksViewModelHash() => r'e13cd7ceffeabed076503a8d003f9b135a8e36b2';

/// The tasks, newest first.
///
/// An intent changes the list at once and writes it behind, so the interface
/// never waits for the database.

abstract class _$TasksViewModel extends $Notifier<List<Task>> {
  List<Task> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Task>, List<Task>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Task>, List<Task>>,
              List<Task>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
