// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The filter chosen on the tasks screen.

@ProviderFor(TasksFiltering)
final tasksFilteringProvider = TasksFilteringProvider._();

/// The filter chosen on the tasks screen.
final class TasksFilteringProvider
    extends $NotifierProvider<TasksFiltering, TasksFilter> {
  /// The filter chosen on the tasks screen.
  TasksFilteringProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tasksFilteringProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tasksFilteringHash();

  @$internal
  @override
  TasksFiltering create() => TasksFiltering();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TasksFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TasksFilter>(value),
    );
  }
}

String _$tasksFilteringHash() => r'1eb2fe69034475fdc43d8b517a4b90065d156a78';

/// The filter chosen on the tasks screen.

abstract class _$TasksFiltering extends $Notifier<TasksFilter> {
  TasksFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TasksFilter, TasksFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TasksFilter, TasksFilter>,
              TasksFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
