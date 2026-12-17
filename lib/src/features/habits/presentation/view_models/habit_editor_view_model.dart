import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_draft.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habit_editor_view_model.g.dart';

/// The draft behind the habit editor: of [original], or of a new habit.
@riverpod
class HabitEditorViewModel extends _$HabitEditorViewModel {
  @override
  HabitDraft build(Habit? original) =>
      original == null ? const HabitDraft() : HabitDraft.of(original);

  /// Changes the name.
  void setName(String name) => state = state.copyWith(name: name);

  /// Changes the icon.
  void setIcon(String key) => state = state.copyWith(iconKey: key);

  /// Changes the color.
  void setHue(double hue) => state = state.copyWith(hue: hue);

  /// Changes the shape.
  void setShape(String key) => state = state.copyWith(shapeKey: key);

  /// Changes the days it is kept on.
  void setWeekdays(Set<int> days) => state = state.copyWith(weekdays: days);

  /// Changes how many times a day completes it.
  void setTarget(int target) => state = state.copyWith(target: target);

  /// Changes what is counted.
  void setUnit(String unit) => state = state.copyWith(unit: unit);

  /// Changes when it reminds, or removes the reminder with null.
  void setReminder(int? minutes) => state = state.copyWith(reminder: minutes);

  /// Stores the draft. Returns false, storing nothing, when it can't be saved.
  bool save() {
    final draft = state;
    if (!draft.canSave) return false;
    final habits = ref.read(habitsViewModelProvider.notifier);
    final original = this.original;
    final name = draft.name.trim();
    if (original == null) {
      habits.add(
        Habit(
          id: ref.read(idGeneratorProvider).newId(),
          name: name,
          iconKey: draft.iconKey,
          hue: draft.hue,
          shapeKey: draft.shapeKey,
          weekdays: draft.weekdays,
          target: draft.target,
          unit: draft.storedUnit,
          reminder: draft.reminder,
          createdAt: ref.read(clockProvider)(),
        ),
      );
    } else {
      // The history, which the editor doesn't show, stays.
      habits.update(
        (habits.byId(original.id) ?? original).copyWith(
          name: name,
          iconKey: draft.iconKey,
          hue: draft.hue,
          shapeKey: draft.shapeKey,
          weekdays: draft.weekdays,
          target: draft.target,
          unit: draft.storedUnit,
          reminder: draft.reminder,
        ),
      );
    }
    return true;
  }
}
