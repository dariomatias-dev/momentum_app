import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_tasks_section.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fixed_clock.dart';
import '../../../../../helpers/pump_with_data.dart';

final DateTime _today = Dates.dayOf(testNow);

Task _task(
  String id, {
  Priority priority = Priority.medium,
  bool done = false,
}) => Task(
  id: id,
  title: id,
  priority: priority,
  due: _today,
  completedAt: done ? testNow : null,
  createdAt: _today,
);

void main() {
  var started = 0;
  setUp(() => started = 0);

  Widget section() => Scaffold(
    body: SingleChildScrollView(
      child: TodayTasksSection(
        taskBuilder: (task) => Text(task.title),
        onNewTask: () => started++,
      ),
    ),
  );

  testWidgets('lists the open tasks in order and folds the finished ones', (
    tester,
  ) async {
    await pumpWithData(
      tester,
      section(),
      overrides: appDataOverrides(
        tasks: [
          _task('low', priority: Priority.low),
          _task('urgent', priority: Priority.urgent),
          _task('finished', done: true),
        ],
      ),
    );

    expect(find.text('For today · 2'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('urgent')).dy,
      lessThan(tester.getTopLeft(find.text('low')).dy),
    );
    expect(find.text('finished'), findsNothing);

    await tester.tap(find.text('Done today · 1'));
    await tester.pumpAndSettle();

    expect(find.text('finished'), findsOneWidget);
  });

  testWidgets('the order saved on the sheet wins', (tester) async {
    final container = await pumpWithData(
      tester,
      section(),
      overrides: appDataOverrides(tasks: [_task('a'), _task('b')]),
    );
    List<String> open() => [
      for (final task in container.read(todayStateProvider).open) task.id,
    ];
    final before = open();

    await tester.tap(find.byTooltip('Reorder tasks'));
    await tester.pumpAndSettle();
    await tester.timedDrag(
      find.byType(ReorderableDragStartListener).first,
      const Offset(0, 100),
      const Duration(milliseconds: 500),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save order'));
    await tester.pumpAndSettle();

    expect(open(), before.reversed);
    expect(
      container.read(allTasksProvider).map((task) => task.position),
      everyElement(isNotNull),
    );
  });

  testWidgets('closing the sheet keeps the order', (tester) async {
    final container = await pumpWithData(
      tester,
      section(),
      overrides: appDataOverrides(tasks: [_task('a'), _task('b')]),
    );

    await tester.tap(find.byTooltip('Reorder tasks'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(
      container.read(allTasksProvider).map((task) => task.position),
      everyElement(isNull),
    );
  });

  testWidgets('says why there is nothing left, offering a new task', (
    tester,
  ) async {
    await pumpWithData(tester, section(), overrides: appDataOverrides());
    expect(find.text('No tasks for today.'), findsOneWidget);

    await tester.tap(find.byTooltip('New task'));

    expect(started, 1);
    expect(find.byTooltip('Reorder tasks'), findsNothing);
  });

  testWidgets('tells a finished day apart', (tester) async {
    await pumpWithData(
      tester,
      section(),
      overrides: appDataOverrides(tasks: [_task('a', done: true)]),
    );

    expect(find.text("All of today's tasks are done."), findsOneWidget);
  });
}
