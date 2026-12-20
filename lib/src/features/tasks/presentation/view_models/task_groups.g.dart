// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_groups.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The sections of the tasks screen.

@ProviderFor(taskSections)
final taskSectionsProvider = TaskSectionsProvider._();

/// The sections of the tasks screen.

final class TaskSectionsProvider
    extends
        $FunctionalProvider<
          List<TaskSection>,
          List<TaskSection>,
          List<TaskSection>
        >
    with $Provider<List<TaskSection>> {
  /// The sections of the tasks screen.
  TaskSectionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskSectionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskSectionsHash();

  @$internal
  @override
  $ProviderElement<List<TaskSection>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<TaskSection> create(Ref ref) {
    return taskSections(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<TaskSection> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<TaskSection>>(value),
    );
  }
}

String _$taskSectionsHash() => r'3912db3ec2863977a7f5c77cebe712413aeb2940';
