import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/habit_editor_sheet.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/reminder_field.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/settle_toast.dart';
import '../../../../../helpers/use_window.dart';

class _Host extends StatelessWidget {
  const new(this.habit);

  final Habit? habit;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: TextButton(
      onPressed: () => showHabitEditor(context, habit: habit),
      child: const Icon(Icons.add),
    ),
  );
}

void main() {
  final stored = Habit(id: 'h', name: 'Water', createdAt: DateTime(2026));

  Future<void> frames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<ProviderContainer> open(
    WidgetTester tester, [
    Habit? habit,
    bool reminders = true,
  ]) async {
    useWindow(tester);
    final container = await pumpWithData(
      tester,
      _Host(habit),
      overrides: [
        ...appDataOverrides(habits: [stored]),
        remindersSupportedProvider.overrideWithValue(reminders),
      ],
    );
    await tester.tap(find.byType(TextButton));
    await frames(tester);
    await frames(tester);
    return container;
  }

  List<String> names(ProviderContainer container) => [
    for (final habit in container.read(habitsViewModelProvider)) habit.name,
  ];

  testWidgets('offers no reminder where none can ring', (tester) async {
    await open(tester, null, false);

    expect(find.byType(ReminderField), findsNothing);
  });

  testWidgets('a named habit can be created', (tester) async {
    final container = await open(tester);

    final create = find.widgetWithText(FilledButton, 'Create habit');
    expect(tester.widget<FilledButton>(create).onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'Read');
    await frames(tester);
    // The sheet is taller than the window.
    await tester.ensureVisible(create);
    await frames(tester);
    await tester.tap(create);
    await frames(tester);

    expect(names(container), ['Water', 'Read']);
    expect(find.byType(HabitEditorSheet), findsNothing);
    expect(find.text('Habit “Read” created'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('the keyboard saves an edited habit', (tester) async {
    final container = await open(tester, stored);

    expect(find.text('Save'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Tea');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await frames(tester);

    expect(names(container), ['Tea']);
    expect(find.text('Habit updated'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('leaving with something typed asks first', (tester) async {
    await open(tester);
    await tester.enterText(find.byType(TextField), 'Read');
    await frames(tester);

    await tester.binding.handlePopRoute();
    await frames(tester);
    await tester.tap(find.text('Keep editing'));
    await frames(tester);
    expect(find.byType(HabitEditorSheet), findsOneWidget);

    await tester.binding.handlePopRoute();
    await frames(tester);
    await tester.tap(find.text('Discard'));
    await frames(tester);
    expect(find.byType(HabitEditorSheet), findsNothing);
  });

  testWidgets('the icon, color and shape picked are saved', (tester) async {
    final container = await open(tester, stored);

    Future<void> pick(Finder finder) async {
      await tester.ensureVisible(finder);
      await frames(tester);
      await tester.tap(finder);
      await frames(tester);
    }

    await pick(find.byTooltip('Icon 3'));
    await pick(find.bySemanticsLabel('Color 2'));
    await pick(find.bySemanticsLabel('Shape 6'));
    await pick(find.text('Save'));

    final saved = container.read(habitsViewModelProvider).single;
    expect((saved.iconKey, saved.hue, saved.shapeKey), ('book', 200, 'gem'));
    await settleToast(tester);
  });

  testWidgets('without a day it says so and cannot be saved', (tester) async {
    final container = await open(tester, stored);

    Future<void> pick(Finder finder) async {
      await tester.ensureVisible(finder);
      await frames(tester);
      await tester.tap(finder);
      await frames(tester);
    }

    await pick(find.text('Weekends'));
    await pick(find.bySemanticsLabel('Saturday'));
    await pick(find.bySemanticsLabel('Sunday'));

    expect(find.text('Choose at least one day.'), findsOneWidget);
    final save = find.widgetWithText(FilledButton, 'Save');
    expect(tester.widget<FilledButton>(save).onPressed, isNull);

    await pick(find.bySemanticsLabel('Monday'));
    await pick(save);
    expect(container.read(habitsViewModelProvider).single.weekdays, {1});
    await settleToast(tester);
  });

  testWidgets('the goal and its unit are saved', (tester) async {
    final container = await open(tester, stored);

    Future<void> pick(Finder finder) async {
      await tester.ensureVisible(finder);
      await frames(tester);
      await tester.tap(finder);
      await frames(tester);
    }

    await pick(find.byTooltip('Raise the goal'));
    await tester.enterText(find.byType(TextField).last, ' cups ');
    await frames(tester);
    await pick(find.text('Save'));

    final saved = container.read(habitsViewModelProvider).single;
    expect((saved.target, saved.unit), (2, 'cups'));
    await settleToast(tester);
  });

  testWidgets('a removed reminder is saved', (tester) async {
    final container = await open(tester, stored.copyWith(reminder: 480));

    Future<void> pick(Finder finder) async {
      await tester.ensureVisible(finder);
      await frames(tester);
      await tester.tap(finder);
      await frames(tester);
    }

    await pick(find.byTooltip('Remove reminder'));
    await pick(find.text('Save'));

    expect(container.read(habitsViewModelProvider).single.reminder, isNull);
    await settleToast(tester);
  });

  testWidgets('leaving an untouched sheet just closes it', (tester) async {
    await open(tester);
    expect(find.byType(AnimatedShape), findsOneWidget);

    await tester.binding.handlePopRoute();
    await frames(tester);

    expect(find.byType(HabitEditorSheet), findsNothing);
  });
}
