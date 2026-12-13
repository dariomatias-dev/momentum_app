// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_data.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Completes when the tasks and habits have been read.

@ProviderFor(appData)
final appDataProvider = AppDataProvider._();

/// Completes when the tasks and habits have been read.

final class AppDataProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Completes when the tasks and habits have been read.
  AppDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDataProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDataHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return appData(ref);
  }
}

String _$appDataHash() => r'18d0b5154a774ccd6b8a512bcc57da065912f6fe';

/// The tasks, for any feature.

@ProviderFor(allTasks)
final allTasksProvider = AllTasksProvider._();

/// The tasks, for any feature.

final class AllTasksProvider
    extends $FunctionalProvider<List<Task>, List<Task>, List<Task>>
    with $Provider<List<Task>> {
  /// The tasks, for any feature.
  AllTasksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allTasksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allTasksHash();

  @$internal
  @override
  $ProviderElement<List<Task>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Task> create(Ref ref) {
    return allTasks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Task> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Task>>(value),
    );
  }
}

String _$allTasksHash() => r'b063ea9ee6ef731c537e17cd3b8ef74bfe18c42d';

/// The habits, for any feature.

@ProviderFor(allHabits)
final allHabitsProvider = AllHabitsProvider._();

/// The habits, for any feature.

final class AllHabitsProvider
    extends $FunctionalProvider<List<Habit>, List<Habit>, List<Habit>>
    with $Provider<List<Habit>> {
  /// The habits, for any feature.
  AllHabitsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allHabitsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allHabitsHash();

  @$internal
  @override
  $ProviderElement<List<Habit>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Habit> create(Ref ref) {
    return allHabits(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Habit> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Habit>>(value),
    );
  }
}

String _$allHabitsHash() => r'4692a7cd8cae5926caf504c7337fac5b9e063834';

/// The settings, for any feature.

@ProviderFor(currentSettings)
final currentSettingsProvider = CurrentSettingsProvider._();

/// The settings, for any feature.

final class CurrentSettingsProvider
    extends $FunctionalProvider<AppSettings, AppSettings, AppSettings>
    with $Provider<AppSettings> {
  /// The settings, for any feature.
  CurrentSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentSettingsHash();

  @$internal
  @override
  $ProviderElement<AppSettings> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppSettings create(Ref ref) {
    return currentSettings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppSettings>(value),
    );
  }
}

String _$currentSettingsHash() => r'037768211c6dc4d45d363398ab88f9ba29b77397';

/// The intents on tasks, for any feature.

@ProviderFor(taskActions)
final taskActionsProvider = TaskActionsProvider._();

/// The intents on tasks, for any feature.

final class TaskActionsProvider
    extends $FunctionalProvider<TasksViewModel, TasksViewModel, TasksViewModel>
    with $Provider<TasksViewModel> {
  /// The intents on tasks, for any feature.
  TaskActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskActionsHash();

  @$internal
  @override
  $ProviderElement<TasksViewModel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TasksViewModel create(Ref ref) {
    return taskActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TasksViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TasksViewModel>(value),
    );
  }
}

String _$taskActionsHash() => r'729bb62ea16c65b5eb29fb591d6381184d92a35b';
