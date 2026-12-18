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

/// The intents on habits, for any feature.

@ProviderFor(habitActions)
final habitActionsProvider = HabitActionsProvider._();

/// The intents on habits, for any feature.

final class HabitActionsProvider
    extends
        $FunctionalProvider<HabitsViewModel, HabitsViewModel, HabitsViewModel>
    with $Provider<HabitsViewModel> {
  /// The intents on habits, for any feature.
  HabitActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitActionsHash();

  @$internal
  @override
  $ProviderElement<HabitsViewModel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HabitsViewModel create(Ref ref) {
    return habitActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HabitsViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HabitsViewModel>(value),
    );
  }
}

String _$habitActionsHash() => r'b4d33454aa4130f8cd56c4b99f177af4b2ad0aff';

/// The intents on the settings, for any feature.

@ProviderFor(settingsActions)
final settingsActionsProvider = SettingsActionsProvider._();

/// The intents on the settings, for any feature.

final class SettingsActionsProvider
    extends
        $FunctionalProvider<
          SettingsViewModel,
          SettingsViewModel,
          SettingsViewModel
        >
    with $Provider<SettingsViewModel> {
  /// The intents on the settings, for any feature.
  SettingsActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsActionsHash();

  @$internal
  @override
  $ProviderElement<SettingsViewModel> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettingsViewModel create(Ref ref) {
    return settingsActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsViewModel>(value),
    );
  }
}

String _$settingsActionsHash() => r'2fd67c90a4f298849a346b2de484487d49cf782c';

/// The intents on the whole of the data, for any feature.

@ProviderFor(backupActions)
final backupActionsProvider = BackupActionsProvider._();

/// The intents on the whole of the data, for any feature.

final class BackupActionsProvider
    extends
        $FunctionalProvider<
          DataMaintenanceViewModel,
          DataMaintenanceViewModel,
          DataMaintenanceViewModel
        >
    with $Provider<DataMaintenanceViewModel> {
  /// The intents on the whole of the data, for any feature.
  BackupActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backupActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backupActionsHash();

  @$internal
  @override
  $ProviderElement<DataMaintenanceViewModel> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DataMaintenanceViewModel create(Ref ref) {
    return backupActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DataMaintenanceViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DataMaintenanceViewModel>(value),
    );
  }
}

String _$backupActionsHash() => r'591f30a4e330eda0be8e57abc2478b48e9f80582';

/// Adds the example data to what is there: the new tasks first, the new
/// habits last.

@ProviderFor(sampleLoader)
final sampleLoaderProvider = SampleLoaderProvider._();

/// Adds the example data to what is there: the new tasks first, the new
/// habits last.

final class SampleLoaderProvider
    extends
        $FunctionalProvider<
          void Function(SampleTexts texts),
          void Function(SampleTexts texts),
          void Function(SampleTexts texts)
        >
    with $Provider<void Function(SampleTexts texts)> {
  /// Adds the example data to what is there: the new tasks first, the new
  /// habits last.
  SampleLoaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sampleLoaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sampleLoaderHash();

  @$internal
  @override
  $ProviderElement<void Function(SampleTexts texts)> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  void Function(SampleTexts texts) create(Ref ref) {
    return sampleLoader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void Function(SampleTexts texts) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void Function(SampleTexts texts)>(
        value,
      ),
    );
  }
}

String _$sampleLoaderHash() => r'a456b3148d78e0a430019f3055abe3887dddc96a';
