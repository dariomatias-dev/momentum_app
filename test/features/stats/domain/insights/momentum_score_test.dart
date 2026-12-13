import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _today = DateTime(2026, 11, 30); // A Monday.
DateTime _ago(int days) => Dates.addDays(_today, -days);

List<Map<String, Object?>> _fixture(String name) => (jsonDecode(
  File('test/fixtures/v1/$name.json').readAsStringSync(),
) as List<Object?>).cast<Map<String, Object?>>();

Task _task({required DateTime due, DateTime? completedAt}) => Task(
  id: 'a',
  title: 'a',
  due: due,
  createdAt: _ago(30),
  completedAt: completedAt,
);

void main() {
  test('stays within 0 and 100 on the stored data', () {
    final momentum = MomentumScore.of(
      _fixture('tasks').map(Task.fromJson).toList(),
      _fixture('habits').map(Habit.fromJson).toList(),
      DateTime(2026, 12, 8),
    );

    expect(momentum.score, inInclusiveRange(0, 100));
    expect(momentum.previous, inInclusiveRange(0, 100));
    expect(momentum.delta, momentum.score - momentum.previous);
  });

  test('without habits or tasks only the active days weigh', () {
    final momentum = MomentumScore.of([], [], _today);

    expect((momentum.score, momentum.previous), (0, 0));
  });

  test('blends tasks and active days, reweighted without habits', () {
    final momentum = MomentumScore.of(
      [
        _task(due: _ago(1), completedAt: _ago(1)),
        _task(due: _ago(2)),
        // Finished long after the week: missed in it.
        _task(due: _ago(3), completedAt: _ago(-5)),
        // Due today and still open: not missed yet.
        _task(due: _today),
      ],
      [],
      _today,
    );

    // (1/3 * 0.35 + 1/7 * 0.25) / 0.6
    expect(momentum.score, 25);
  });

  test('a full week of a habit scores 100', () {
    var habit = Habit(id: 'h', name: 'x', createdAt: _ago(6));
    for (var day = 0; day < 7; day++) {
      habit = habit.toggled(_ago(day));
    }

    expect(MomentumScore.of([], [habit], _today).score, 100);
  });

  test('a pending today does not count against a habit', () {
    final habit = Habit(
      id: 'h',
      name: 'x',
      createdAt: _ago(1),
    ).toggled(_ago(1));

    // (1 * 0.4 + 1/7 * 0.25) / 0.65
    expect(MomentumScore.of([], [habit], _today).score, 67);
  });
}
