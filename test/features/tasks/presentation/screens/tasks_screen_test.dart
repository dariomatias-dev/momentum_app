import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/core/widgets/task_tile.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_empty_state.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/use_window.dart';

final DateTime _today = Dates.dayOf(testNow);

Task _task(String id, {int due = 0, bool done = false}) => Task(
  id: id,
  title: id,
  due: Dates.addDays(_today, due),
  category: id == 'work' ? TaskCategory.work : TaskCategory.personal,
  completedAt: done ? testNow : null,
  createdAt: _today,
);

void main() {
  var started = 0;
  setUp(() => started = 0);

  Future<void> pump(WidgetTester tester, List<Task> tasks) async {
    useWindow(tester, const Size(412, 1400));
    await pumpWithData(
      tester,
      Scaffold(body: TasksScreen(onNewTask: () => started++)),
      overrides: appDataOverrides(tasks: tasks),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Finder chip(String label) => find.ancestor(
    of: find.text(label),
    matching: find.byWidgetPredicate((widget) => widget is RawChip),
  );

  TaskTile tile(WidgetTester tester, String id) => tester.widget<TaskTile>(
    find.byWidgetPredicate(
      (widget) => widget is TaskTile && widget.task.id == id,
    ),
  );

  testWidgets('lists the groups, the late one in the error color', (
    tester,
  ) async {
    await pump(tester, [_task('late', due: -1), _task('now')]);

    final late = tester.widget<SectionHeader>(
      find.widgetWithText(SectionHeader, 'Overdue'),
    );
    final error = Theme.of(tester.element(find.byType(TasksScreen)))
        .colorScheme
        .error;
    expect(late.color, error);
    expect(find.byType(SliverList), findsOneWidget);
    expect(tile(tester, 'now').showDue, isFalse);
    expect(tile(tester, 'late').showDue, isTrue);
  });

  testWidgets('filters by status, category and search', (tester) async {
    await pump(tester, [
      _task('work'),
      _task('home', due: 3),
      _task('old', done: true),
    ]);

    await tap(tester, chip('Done'));
    expect(find.text('old'), findsOneWidget);
    expect(find.text('work'), findsNothing);
    expect(find.widgetWithText(SectionHeader, 'Today'), findsOneWidget);

    await tap(tester, chip('Open'));
    await tap(tester, chip('Work'));
    expect(find.byType(TaskTile), findsOneWidget);
    await tap(tester, chip('Work'));
    expect(find.byType(TaskTile), findsNWidgets(2));

    await tester.enterText(find.byType(SearchBar), 'hom');
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(TaskTile), findsOneWidget);

    await tester.enterText(find.byType(SearchBar), 'zzz');
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Nothing found'), findsOneWidget);
    await tester.tapAt(const Offset(5, 1390));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('invites a new task when there is none', (tester) async {
    await pump(tester, []);
    expect(find.text('All caught up'), findsOneWidget);

    await tap(tester, find.text('New task'));

    expect(started, 1);
  });

  testWidgets('says where finished tasks will show', (tester) async {
    await pump(tester, []);

    await tap(tester, chip('Done'));

    expect(find.text('No achievements yet'), findsOneWidget);
  });

  group('on a wide window', () {
    Future<void> pumpWide(WidgetTester tester, Size size) async {
      await pump(tester, [
        for (var day = 0; day < 12; day++) _task('task $day', due: day),
      ]);
      tester.view.physicalSize = size;
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    testWidgets('the filters stay beside the list as it scrolls', (
      tester,
    ) async {
      await pumpWide(tester, const Size(1200, 700));
      final search = find.byType(SearchBar);
      final resting = tester.getRect(search);
      expect(
        resting.right,
        lessThan(tester.getTopLeft(find.byType(TaskTile).first).dx),
      );

      for (final distance in [-40.0, -300.0, -5000.0]) {
        await tester.drag(
          find.byType(TaskTile).hitTestable().first,
          Offset(0, distance),
        );
        await tester.pumpAndSettle();
        expect(tester.getRect(search), resting);
      }
      expect(find.text('task 11'), findsOneWidget);

      await tester.tap(chip('Done'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(TaskTile), findsNothing);
      expect(find.byType(TasksEmptyState), findsOneWidget);
    });

    testWidgets('a short one still reaches every filter', (tester) async {
      await pumpWide(tester, const Size(900, 320));

      await tap(tester, chip('Errands'));

      expect(find.byType(TaskTile), findsNothing);
    });

    testWidgets('folding the device keeps the search', (tester) async {
      await pumpWide(tester, const Size(900, 900));
      await tester.enterText(find.byType(SearchBar), 'task 1');
      await tester.pump(const Duration(seconds: 1));

      tester.view.physicalSize = phoneWindow;
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(
        tester.widget<EditableText>(find.byType(EditableText)).controller.text,
        'task 1',
      );
      expect(find.text('task 2'), findsNothing);
    });
  });
}
