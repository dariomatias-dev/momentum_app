import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

final _today = DateTime(2026, 11, 30);

Task _task({
  DateTime? due,
  int? time,
  DateTime? completedAt,
  List<Subtask> subtasks = const [],
}) => Task(
  id: 'a',
  title: 'x',
  createdAt: _today,
  due: due,
  time: time,
  completedAt: completedAt,
  subtasks: subtasks,
);

void main() {
  test('the stored tasks are written back unchanged', () {
    final source = File('test/fixtures/v1/tasks.json').readAsStringSync();
    final tasks = [
      for (final item in jsonDecode(source) as List<Object?>)
        Task.fromJson(item! as Map<String, Object?>),
    ];

    expect(jsonEncode([for (final task in tasks) task.toJson()]), source);
  });

  test('missing or unknown fields take defaults', () {
    final task = Task.fromJson({
      'id': 'a',
      'title': 'x',
      'priority': 'extreme',
      'createdAt': _today.toIso8601String(),
      'subtasks': [
        {'id': 's', 'title': 'y'},
      ],
    });

    expect(task.priority, Priority.medium);
    expect(task.category, TaskCategory.personal);
    expect(task.notes, isEmpty);
    expect(task.remind, isFalse);
    expect(task.due, isNull);
    expect(task.recurrence, isNull);
    expect(task.subtasks, const [Subtask(id: 's', title: 'y')]);
  });

  test('is overdue only while open and past its day', () {
    final yesterday = DateTime(2026, 11, 29);
    final now = DateTime(2026, 11, 30, 18);

    expect(_task(due: yesterday).isOverdue(now), isTrue);
    expect(_task(due: _today).isOverdue(now), isFalse);
    expect(_task().isOverdue(now), isFalse);
    expect(_task(due: yesterday, completedAt: now).isOverdue(now), isFalse);
  });

  test('the checklist counts as partial completion', () {
    const items = [
      Subtask(id: '1', title: 'a', done: true),
      Subtask(id: '2', title: 'b'),
      Subtask(id: '3', title: 'c'),
    ];

    expect(_task(subtasks: items).subtasksDone, 1);
    expect(_task(subtasks: items).completion, 0.25);
    expect(_task().completion, 0);
    expect(_task(completedAt: _today).completion, 1);
  });

  test('dueAt needs a day and a time', () {
    expect(
      _task(due: _today, time: 14 * 60 + 5).dueAt,
      DateTime(2026, 11, 30, 14, 5),
    );
    expect(_task(due: _today).dueAt, isNull);
    expect(_task(time: 60).dueAt, isNull);
  });

  test('optional values can be cleared', () {
    final task = _task(due: _today, time: 60);

    expect(task.copyWith(due: null).due, isNull);
    expect(task.copyWith(title: 'y').time, 60);
  });
}
