import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_draft.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_editor_view_model.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';

final Habit _stored = Habit(
  id: 'h',
  name: 'Water',
  createdAt: DateTime(2026),
  iconKey: 'book',
  target: 3,
  unit: 'glasses',
  reminder: 480,
  completions: {'2026-12-01'},
);

void main() {
  Future<ProviderContainer> open(Habit? habit) async {
    final container = ProviderContainer(
      overrides: appDataOverrides(habits: [_stored]),
    );
    addTearDown(container.dispose);
    await container.read(appDataProvider.future);
    container.listen(habitEditorViewModelProvider(habit), (_, _) {});
    return container;
  }

  test('a new habit starts every day, once a day', () async {
    final container = await open(null);
    final draft = container.read(habitEditorViewModelProvider(null));

    expect(draft.iconKey, 'water');
    expect(draft.hue, HabitColors.hues[6]);
    expect(draft.weekdays, {1, 2, 3, 4, 5, 6, 7});
    expect(draft.target, 1);
    expect(draft.canSave, isFalse);
    expect(draft.differsFrom(null), isFalse);
  });

  test('saving adds the habit, with the name trimmed', () async {
    final container = await open(null);
    final editor = container.read(habitEditorViewModelProvider(null).notifier);

    expect(editor.save(), isFalse);
    editor.setName('  Read  ');
    expect(editor.save(), isTrue);

    final added = container.read(habitsViewModelProvider).last;
    expect(added.name, 'Read');
    expect(added.createdAt, testNow);
    expect(added.unit, isEmpty);
  });

  test('saving an edit keeps the history', () async {
    final container = await open(_stored);
    final editor = container.read(
      habitEditorViewModelProvider(_stored).notifier,
    )..setName('Tea');

    expect(editor.save(), isTrue);

    expect(
      container.read(habitsViewModelProvider).single,
      _stored.copyWith(name: 'Tea'),
    );
  });

  test('tells whether closing would lose something', () {
    final draft = HabitDraft.of(_stored);

    expect(draft.differsFrom(_stored), isFalse);
    for (final changed in [
      draft.copyWith(name: 'Tea'),
      draft.copyWith(iconKey: 'run'),
      draft.copyWith(hue: 95),
      draft.copyWith(shapeKey: 'gem'),
      draft.copyWith(weekdays: {1}),
      draft.copyWith(target: 4),
      draft.copyWith(unit: 'cups'),
      draft.copyWith(reminder: null),
    ]) {
      expect(changed.differsFrom(_stored), isTrue, reason: '$changed');
    }
  });

  test('a habit done once a day keeps no unit', () {
    const draft = HabitDraft(name: 'a', unit: 'cups');

    expect(draft.storedUnit, isEmpty);
    expect(draft.copyWith(target: 2).storedUnit, 'cups');
    expect(draft.copyWith(weekdays: {}).canSave, isFalse);
  });
}
