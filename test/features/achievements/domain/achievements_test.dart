import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/achievements/domain/achievements.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _today = DateTime(2026, 12, 2);
DateTime _day(int offset) => Dates.addDays(_today, offset);

void main() {
  var habit = Habit(id: 'h', name: 'Read', createdAt: _day(-10));
  for (var offset = -6; offset <= 0; offset++) {
    habit = habit.toggled(_day(offset));
  }

  test('the ids and goals are stable', () {
    expect(
      [
        for (final milestone in Milestone.values)
          (milestone.name, milestone.goal),
      ],
      [
        ('habits3', 3),
        ('tasks10', 10),
        ('streak7', 7),
        ('perfect1', 1),
        ('tasks100', 100),
        ('streak30', 30),
        ('perfect7', 7),
        ('streak100', 100),
        ('tasks500', 500),
      ],
    );
  });

  test('a week of a habit unlocks its milestones', () {
    final all = Achievements.evaluate(const [], [habit], _today);

    expect(
      [
        for (final a in all)
          if (a.unlocked) a.id,
      ],
      ['streak7', 'perfect1', 'perfect7'],
    );
  });

  test('each kind counts its own data', () {
    final tasks = [
      for (var i = 0; i < 5; i++)
        Task(id: '$i', title: 'x', createdAt: _today, completedAt: _today),
    ];

    final all = Achievements.evaluate(tasks, [habit], _today);
    final values = {for (final a in all) a.milestone: a.value};

    expect(values[Milestone.habits3], 1);
    expect(values[Milestone.tasks10], 5);
    expect(values[Milestone.streak30], 7);
    expect(values[Milestone.perfect7], 7);
  });

  test('progress stops at the goal', () {
    expect(const Achievement(Milestone.tasks10, 5).ratio, 0.5);
    expect(const Achievement(Milestone.tasks10, 25).ratio, 1);
  });

  test('only achievements not seen yet are fresh', () {
    final all = Achievements.evaluate(const [], [habit], _today);

    expect(Achievements.fresh(all, {'streak7'}).map((a) => a.id), [
      'perfect1',
      'perfect7',
    ]);
  });
}
