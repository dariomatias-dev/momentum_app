import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/app_database_connection.dart';
import 'package:momentum/src/core/database/database_providers.dart';

void main() {
  late AppDatabase database;

  setUp(() => database = AppDatabase(NativeDatabase.memory()));
  tearDown(() => database.close());

  Future<int> count(TableInfo<Table, Object?> table) async =>
      (await database.select(table).get()).length;

  test('creates the six tables', () {
    expect(database.allTables.map((table) => table.actualTableName), [
      'tasks',
      'subtasks',
      'habits',
      'habit_completions',
      'habit_progress',
      'habit_skips',
    ]);
  });

  test('deleting a task deletes its checklist', () async {
    await database
        .into(database.tasksTable)
        .insert(
          TasksTableCompanion.insert(
            id: 't',
            title: 'x',
            notes: '',
            priority: 'medium',
            category: 'personal',
            remind: false,
            createdAt: 0,
          ),
        );
    await database
        .into(database.subtasksTable)
        .insert(
          SubtasksTableCompanion.insert(
            taskId: 't',
            id: 's',
            title: 'y',
            done: false,
            sortIndex: 0,
          ),
        );

    await database.delete(database.tasksTable).go();

    expect(await count(database.subtasksTable), 0);
  });

  test('deleting a habit deletes its history', () async {
    await database
        .into(database.habitsTable)
        .insert(
          HabitsTableCompanion.insert(
            id: 'h',
            name: 'x',
            iconKey: 'star',
            hue: 1,
            shapeKey: 'gem',
            weekdays: 1,
            target: 2,
            unit: '',
            createdAt: 0,
            sortIndex: 0,
          ),
        );
    const day = '2026-12-08';
    await database
        .into(database.habitCompletionsTable)
        .insert(HabitCompletionsTableCompanion.insert(habitId: 'h', day: day));
    await database
        .into(database.habitProgressTable)
        .insert(
          HabitProgressTableCompanion.insert(habitId: 'h', day: day, count: 1),
        );
    await database
        .into(database.habitSkipsTable)
        .insert(HabitSkipsTableCompanion.insert(habitId: 'h', day: day));

    await database.delete(database.habitsTable).go();

    expect(await count(database.habitCompletionsTable), 0);
    expect(await count(database.habitProgressTable), 0);
    expect(await count(database.habitSkipsTable), 0);
  });

  test('the connection opens the file in the given folder', () async {
    final folder = Directory.systemTemp.createTempSync('momentum');
    addTearDown(() => folder.deleteSync(recursive: true));
    final onDisk = AppDatabase(
      openAppDatabaseConnection(directory: () async => folder),
    );

    await onDisk.select(onDisk.tasksTable).get();
    await onDisk.close();

    expect(File('${folder.path}/$appDatabaseFileName').existsSync(), isTrue);
  });

  test('the app provides one database and closes it', () {
    final container = ProviderContainer();

    expect(
      container.read(appDatabaseProvider),
      same(container.read(appDatabaseProvider)),
    );
    container.dispose();
  });
}
