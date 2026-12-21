import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

Habit _habit({String icon = 'water', String shape = 'gem'}) => Habit(
  id: 'h',
  name: 'x',
  iconKey: icon,
  shapeKey: shape,
  createdAt: DateTime(2026),
);

void main() {
  test('each priority has its own shape and color', () {
    final scheme = ColorScheme.fromSeed(seedColor: Colors.blue);

    expect(Priority.values.map((priority) => priority.shape), [
      MShape.circle,
      MShape.softSquare,
      MShape.cookie4,
      MShape.burst,
    ]);
    expect(Priority.values.map((priority) => priority.color(scheme)), [
      scheme.outline,
      scheme.secondary,
      scheme.tertiary,
      scheme.error,
    ]);
  });

  test('each category has its own icon', () {
    final icons = TaskCategory.values.map((category) => category.icon);

    expect(icons.toSet(), hasLength(TaskCategory.values.length));
  });

  test('each of the 24 icon keys has its own icon', () {
    expect(habitIcons, hasLength(24));
    expect(habitIcons.values.toSet(), hasLength(24));
    for (final MapEntry(:key, :value) in habitIcons.entries) {
      expect(_habit(icon: key).icon, value);
    }
  });

  test('every shape key gives its shape', () {
    for (final shape in MShape.values) {
      expect(_habit(shape: shape.name).shape, shape);
    }
  });

  test('unknown keys fall back to the defaults', () {
    final habit = _habit(icon: '?', shape: '?');

    expect(habit.icon, Icons.star_rounded);
    expect(habit.shape, MShape.cookie9);
  });

  test(
    'a count is shown against the goal, with its unit when there is one',
    () {
      final habit = _habit().copyWith(target: 8);

      expect(habit.countLabel(3), '3/8');
      expect(habit.copyWith(unit: 'glasses').countLabel(3), '3/8 glasses');
    },
  );

  test('each kind of milestone has its own icon and shape', () {
    expect({
      for (final kind in AchievementKind.values) kind.icon,
    }, hasLength(AchievementKind.values.length));
    expect({
      for (final kind in AchievementKind.values) kind.shape,
    }, hasLength(AchievementKind.values.length));
  });

  test('a change of momentum points where it went', () {
    expect(
      [
        for (final delta in [3, 0, -2]) momentumTrend(delta),
      ],
      [
        Icons.trending_up_rounded,
        Icons.trending_flat_rounded,
        Icons.trending_down_rounded,
      ],
    );
  });
}
