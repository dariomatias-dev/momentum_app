import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/features/tasks/data/mappers/task_mapper.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

void main() {
  final fixtures = [
    for (final item in jsonDecode(
      File('test/fixtures/v1/tasks.json').readAsStringSync(),
    ) as List<Object?>)
      Task.fromJson(item! as Map<String, Object?>),
  ];

  test('every fixture survives the database', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database.taskDao.upsertAll([
      for (final task in fixtures) TaskMapper.toRecord(task),
    ]);
    final loaded = await database.taskDao.loadAll();

    expect(fixtures, isNotEmpty);
    expect(loaded.map(TaskMapper.toEntity), fixtures);
  });

  test('keeps each kind of recurrence', () {
    for (final recurrence in [
      null,
      const Recurrence.daily(),
      const Recurrence.weekly({1, 7}),
      const Recurrence.monthly(31),
    ]) {
      final task = Task(
        id: 't',
        title: 'x',
        createdAt: DateTime(2026, 12, 8, 10, 30, 0, 1, 2),
        recurrence: recurrence,
      );

      expect(TaskMapper.toEntity(TaskMapper.toRecord(task)), task);
    }
  });

  test('unknown names fall back to the defaults', () {
    final record = TaskMapper.toRecord(
      Task(id: 't', title: 'x', createdAt: DateTime(2026)),
    );

    final task = TaskMapper.toEntity((
      task: record.task.copyWith(priority: '?', category: '?'),
      subtasks: record.subtasks,
    ));

    expect(task.priority, Priority.medium);
    expect(task.category, TaskCategory.personal);
  });
}
