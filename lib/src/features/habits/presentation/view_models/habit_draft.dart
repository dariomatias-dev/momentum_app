import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

part 'habit_draft.freezed.dart';

/// A habit as it is being written.
@freezed
abstract class HabitDraft with _$HabitDraft {
  /// A new habit: every day, once a day.
  const factory({
    @Default('') String name,
    @Default('water') String iconKey,
    @Default(25) double hue,
    @Default('cookie9') String shapeKey,
    @Default(<int>{1, 2, 3, 4, 5, 6, 7}) Set<int> weekdays,
    @Default(1) int target,
    @Default('') String unit,
    int? reminder,
  }) = _HabitDraft;

  const new _();

  /// The draft of a [habit] being edited.
  factory of(Habit habit) => HabitDraft(
    name: habit.name,
    iconKey: habit.iconKey,
    hue: habit.hue,
    shapeKey: habit.shapeKey,
    weekdays: habit.weekdays,
    target: habit.target,
    unit: habit.unit,
    reminder: habit.reminder,
  );

  /// Whether it can be saved: it needs a name and at least one day.
  bool get canSave => name.trim().isNotEmpty && weekdays.isNotEmpty;

  /// The unit as stored: only a counter has one.
  String get storedUnit => target > 1 ? unit.trim() : '';

  /// Whether closing now would lose something typed or changed since
  /// [original], null for a new habit.
  bool differsFrom(Habit? original) {
    if (original == null) return name.trim().isNotEmpty;
    return name.trim() != original.name ||
        iconKey != original.iconKey ||
        hue != original.hue ||
        shapeKey != original.shapeKey ||
        !setEquals(weekdays, original.weekdays) ||
        target != original.target ||
        storedUnit != original.unit ||
        reminder != original.reminder;
  }
}
