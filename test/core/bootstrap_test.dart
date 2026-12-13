import 'dart:async';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../helpers/fake_habit_repository.dart';
import '../helpers/fake_key_value_storage.dart';
import '../helpers/fake_system_colors.dart';
import '../helpers/fake_task_repository.dart';

void main() {
  final task = Task(id: 't', title: 'x', createdAt: DateTime(2026));
  final habit = Habit(id: 'h', name: 'x', createdAt: DateTime(2026));

  test('the settings are ready before the first frame and the data '
      'follows', () async {
    final storage = FakeKeyValueStorage()
      ..values[SettingsRepositoryImpl.key] = '{"themeMode":"dark"}';

    final container = await bootstrap(
      overrides: [
        keyValueStorageProvider.overrideWithValue(storage),
        systemColorsProvider.overrideWithValue(
          FakeSystemColors(() async => const Color(0xFF123456)),
        ),
        taskRepositoryProvider.overrideWithValue(FakeTaskRepository([task])),
        habitRepositoryProvider.overrideWithValue(FakeHabitRepository([habit])),
      ],
    );
    addTearDown(container.dispose);

    expect(
      container.read(settingsViewModelProvider).themeMode,
      ThemePreference.dark,
    );
    expect(container.read(systemAccentProvider), const Color(0xFF123456));

    await container.read(appDataProvider.future);

    expect(container.read(tasksViewModelProvider), [task]);
    expect(container.read(habitsViewModelProvider), [habit]);
  });

  test('does not wait for a slow system color', () async {
    final never = Completer<Color?>();

    final container = await bootstrap(
      overrides: [
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
        systemColorsProvider.overrideWithValue(
          FakeSystemColors(() => never.future),
        ),
        taskRepositoryProvider.overrideWithValue(FakeTaskRepository()),
        habitRepositoryProvider.overrideWithValue(FakeHabitRepository()),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(systemAccentProvider), isNull);
  });
}
