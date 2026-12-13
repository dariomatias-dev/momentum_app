@Tags(['slow'])
library;

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../helpers/fake_error_reporter.dart';

void main() {
  test('loads years of use within the startup budget', () async {
    final folder = Directory.systemTemp.createTempSync('momentum');
    addTearDown(() => folder.deleteSync(recursive: true));
    final database = AppDatabase(NativeDatabase(File('${folder.path}/db')));
    addTearDown(database.close);
    final reporter = FakeErrorReporter();
    final tasks = TaskRepositoryImpl(database.taskDao, reporter);
    final habits = HabitRepositoryImpl(database.habitDao, reporter);
    final today = DateTime(2026, 12, 8);

    await tasks.upsertAll([
      for (var i = 0; i < 1000; i++)
        Task(
          id: 't$i',
          title: 'Task $i',
          createdAt: today,
          due: today,
          subtasks: const [Subtask(id: '1', title: 'one')],
        ),
    ]);
    await habits.upsertAll([
      for (var i = 0; i < 50; i++)
        Habit(
          id: 'h$i',
          name: 'Habit $i',
          createdAt: today,
          completions: {
            for (var day = 0; day < 365; day++)
              Dates.key(Dates.addDays(today, -day)),
          },
        ),
    ]);

    // The best of a few reads, so a busy machine doesn't decide the result.
    var best = const Duration(days: 1);
    for (var run = 0; run < 5; run++) {
      final watch = Stopwatch()..start();
      final (loadedTasks, loadedHabits) = await (
        tasks.loadAll(),
        habits.loadAll(),
      ).wait;
      watch.stop();
      expect(loadedTasks, hasLength(1000));
      expect(loadedHabits, hasLength(50));
      expect(loadedHabits.last.completions, hasLength(365));
      if (watch.elapsed < best) best = watch.elapsed;
    }
    printOnFailure('Loaded in ${best.inMilliseconds} ms');
    // Only visible when run on its own: the number goes in the change notes.
    // ignore: avoid_print
    print('Loaded in ${best.inMilliseconds} ms');

    expect(best, lessThan(const Duration(milliseconds: 150)));
  });
}
