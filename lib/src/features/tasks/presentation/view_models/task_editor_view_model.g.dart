// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_editor_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The draft behind the task editor: of [original], or of a new task.

@ProviderFor(TaskEditorViewModel)
final taskEditorViewModelProvider = TaskEditorViewModelFamily._();

/// The draft behind the task editor: of [original], or of a new task.
final class TaskEditorViewModelProvider
    extends $NotifierProvider<TaskEditorViewModel, TaskDraft> {
  /// The draft behind the task editor: of [original], or of a new task.
  TaskEditorViewModelProvider._({
    required TaskEditorViewModelFamily super.from,
    required Task? super.argument,
  }) : super(
         retry: null,
         name: r'taskEditorViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$taskEditorViewModelHash();

  @override
  String toString() {
    return r'taskEditorViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TaskEditorViewModel create() => TaskEditorViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskDraft value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskDraft>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is TaskEditorViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$taskEditorViewModelHash() =>
    r'0e84057d9d7e6cb80a6b1f44e49ea3ecf3cb07ff';

/// The draft behind the task editor: of [original], or of a new task.

final class TaskEditorViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          TaskEditorViewModel,
          TaskDraft,
          TaskDraft,
          TaskDraft,
          Task?
        > {
  TaskEditorViewModelFamily._()
    : super(
        retry: null,
        name: r'taskEditorViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The draft behind the task editor: of [original], or of a new task.

  TaskEditorViewModelProvider call(Task? original) =>
      TaskEditorViewModelProvider._(argument: original, from: this);

  @override
  String toString() => r'taskEditorViewModelProvider';
}

/// The draft behind the task editor: of [original], or of a new task.

abstract class _$TaskEditorViewModel extends $Notifier<TaskDraft> {
  late final _$args = ref.$arg as Task?;
  Task? get original => _$args;

  TaskDraft build(Task? original);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TaskDraft, TaskDraft>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TaskDraft, TaskDraft>,
              TaskDraft,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
