import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import 'fake_habit_repository.dart';
import 'fake_key_value_storage.dart';
import 'fake_task_repository.dart';
import 'fixed_clock.dart';

/// The app holding [tasks] and [habits], in memory, at [now].
List<Override> appDataOverrides({
  List<Task> tasks = const [],
  List<Habit> habits = const [],
  DateTime? now,
}) => [
  taskRepositoryProvider.overrideWithValue(FakeTaskRepository(tasks)),
  habitRepositoryProvider.overrideWithValue(FakeHabitRepository(habits)),
  keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
  clockProvider.overrideWithValue(fixedClock(now)),
];
