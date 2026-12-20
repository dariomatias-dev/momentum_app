import 'package:app_ui/app_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/core/widgets/task_tile.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../helpers/app_data_overrides.dart';
import '../../helpers/fixed_clock.dart';
import '../../helpers/pump_with_data.dart';
import '../../helpers/settle_toast.dart';

final DateTime _today = Dates.dayOf(testNow);

Task _task(
  String id, {
  int due = 0,
  Priority priority = Priority.medium,
  Recurrence? recurrence,
}) => Task(
  id: id,
  title: id,
  due: Dates.addDays(_today, due),
  priority: priority,
  recurrence: recurrence,
  createdAt: _today,
);

/// The rows of every task, as a screen shows them.
final _list = Scaffold(
  body: Consumer(
    builder: (context, ref, _) => ListView(
      children: [
        for (final task in ref.watch(allTasksProvider))
          TaskTile(key: ValueKey(task.id), task: task),
      ],
    ),
  ),
);

void main() {
  Future<ProviderContainer> pump(WidgetTester tester, List<Task> tasks) =>
      pumpWithData(tester, _list, overrides: appDataOverrides(tasks: tasks));

  Task? stored(ProviderContainer container, String id) => container
      .read(allTasksProvider)
      .where((task) => task.id == id)
      .firstOrNull;

  Future<void> swipe(WidgetTester tester, String title, double dx) async {
    await tester.drag(find.text(title).first, Offset(dx, 0));
    // The row leaves and the toast arrives.
    for (var frame = 0; frame < 10; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('tells what a task carries, lateness in the error color', (
    tester,
  ) async {
    await pump(tester, [
      _task('late', due: -1, priority: Priority.urgent).copyWith(
        time: 9 * 60,
        remind: true,
        notes: 'n',
        recurrence: const Recurrence.daily(),
        subtasks: [
          for (var i = 1; i <= 6; i++)
            Subtask(id: '$i', title: 'item $i', done: i == 1),
        ],
      ),
    ]);

    final overdue = tester.widget<IconLabel>(
      find.widgetWithText(IconLabel, 'Overdue · Yesterday'),
    );
    final error = Theme.of(tester.element(find.byType(TaskTile)))
        .colorScheme
        .error;
    expect(overdue.color, error);
    for (final text in ['09:00', '1/6', 'Personal', 'Urgent', '+2 items']) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.byTooltip('Every day'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_rounded), findsOneWidget);
    expect(find.byIcon(Icons.notes_rounded), findsOneWidget);
  });

  testWidgets('checking saves after a beat, with undo', (tester) async {
    final container = await pump(tester, [_task('a')]);

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump();
    expect(stored(container, 'a')!.isDone, isFalse);
    expect(tester.widget<ShapeCheck>(find.byType(ShapeCheck)).checked, isTrue);

    await tester.pump(TaskTile.commitDelay);
    await tester.pump(const Duration(seconds: 1));

    expect(stored(container, 'a')!.isDone, isTrue);
    expect(find.text('Task completed'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pump();
    expect(stored(container, 'a')!.isDone, isFalse);
    await settleToast(tester);
  });

  testWidgets('a second tap in time takes the check back', (tester) async {
    final container = await pump(tester, [_task('a')]);

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byType(ShapeCheck));
    await tester.pump(const Duration(seconds: 1));

    expect(stored(container, 'a')!.isDone, isFalse);
  });

  testWidgets('unchecking a finished task reopens it', (tester) async {
    final container = await pump(tester, [
      _task('a').copyWith(completedAt: testNow),
    ]);

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump(const Duration(seconds: 1));

    expect(stored(container, 'a')!.isDone, isFalse);
  });

  testWidgets('a check is saved even if the row goes away', (tester) async {
    final shown = ValueNotifier(true);
    addTearDown(shown.dispose);
    final list = ValueListenableBuilder(
      valueListenable: shown,
      builder: (context, visible, _) => visible ? _list : const SizedBox(),
    );
    final container = await pumpWithData(
      tester,
      list,
      overrides: appDataOverrides(tasks: [_task('a')]),
    );
    await tester.tap(find.byType(ShapeCheck));
    await tester.pump();

    shown.value = false;
    await tester.pump();

    expect(stored(container, 'a')!.isDone, isTrue);
  });

  testWidgets('tells when a repeating task comes back', (tester) async {
    await pump(tester, [_task('a', recurrence: const Recurrence.daily())]);

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump(TaskTile.commitDelay);
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Completed · next tomorrow'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('swiping right completes and reopens', (tester) async {
    final container = await pump(tester, [_task('a')]);

    await swipe(tester, 'a', 500);
    expect(stored(container, 'a')!.isDone, isTrue);
    expect(find.text('Task completed'), findsOneWidget);
    await settleToast(tester);

    await swipe(tester, 'a', 500);
    expect(stored(container, 'a')!.isDone, isFalse);
    expect(find.text('Task reopened'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('swiping left deletes, and undo puts it back in place', (
    tester,
  ) async {
    final container = await pump(tester, [_task('a'), _task('b'), _task('c')]);
    List<String> ids() => [
      for (final task in container.read(allTasksProvider)) task.id,
    ];
    final before = ids();

    await swipe(tester, 'b', -600);
    expect(ids(), isNot(contains('b')));
    expect(find.text('“b” deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump(const Duration(seconds: 1));

    expect(ids(), before);
    await settleToast(tester);
  });

  testWidgets('checklist items are checked in place', (tester) async {
    final container = await pump(tester, [
      _task('a').copyWith(
        subtasks: const [Subtask(id: '1', title: 'item')],
      ),
    ]);

    await tester.tap(find.text('item'));
    await tester.pump();

    expect(stored(container, 'a')!.subtasks.single.done, isTrue);
  });

  testWidgets('a screen reader can complete and delete', (tester) async {
    final semantics = tester.ensureSemantics();
    final container = await pump(tester, [_task('a')]);
    final actions = tester
        .widgetList<Semantics>(
          find.descendant(
            of: find.byType(TaskTile),
            matching: find.byType(Semantics),
          ),
        )
        .first
        .properties
        .customSemanticsActions!;

    actions[const CustomSemanticsAction(label: 'Complete')]!();
    await tester.pump(const Duration(seconds: 1));
    expect(stored(container, 'a')!.isDone, isTrue);
    await settleToast(tester);

    actions[const CustomSemanticsAction(label: 'Delete')]!();
    await tester.pump(const Duration(seconds: 1));
    expect(stored(container, 'a'), isNull);
    await settleToast(tester);
    semantics.dispose();
  });
}
