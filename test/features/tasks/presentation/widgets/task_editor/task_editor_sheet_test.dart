import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/task_editor_sheet.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fake_notification_permission_service.dart';
import '../../../../../helpers/fixed_clock.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/settle_toast.dart';
import '../../../../../helpers/use_window.dart';

final DateTime _today = Dates.dayOf(testNow);
final _task = Task(
  id: 't',
  title: 'water',
  notes: 'twice',
  due: _today,
  createdAt: _today,
);

void main() {
  Future<ProviderContainer> open(WidgetTester tester, {Task? task}) async {
    useWindow(tester);
    final container = await pumpWithData(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showTaskEditor(context, task: task),
            child: const Text('open'),
          ),
        ),
      ),
      overrides: [
        ...appDataOverrides(tasks: [?task]),
        notificationPermissionServiceProvider.overrideWithValue(
          FakeNotificationPermissionService(
            NotificationPermissionStatus.granted,
          ),
        ),
      ],
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return container;
  }

  Finder title() => find.byType(TextField).first;
  // The actions may be below the fold of the sheet.
  Future<void> tapAction(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.text(label));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label));
  }

  List<String> titles(ProviderContainer container) => [
    for (final task in container.read(allTasksProvider)) task.title,
  ];
  bool canSave(WidgetTester tester) =>
      tester.widget<EditorActions>(find.byType(EditorActions)).onPrimary !=
      null;

  testWidgets('adds a task once it has a title', (tester) async {
    final container = await open(tester);
    expect(find.text('New task'), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
    expect(canSave(tester), isFalse);

    await tester.enterText(title(), 'call');
    await tester.enterText(find.byType(TextField).at(1), 'soon');
    await tester.pump();
    await tapAction(tester, 'Add');
    await tester.pumpAndSettle();

    expect(titles(container), ['call']);
    expect(container.read(allTasksProvider).single.notes, 'soon');
    expect(find.byType(TaskEditorSheet), findsNothing);
    expect(find.text('Task added for today'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('saves the priority and category chosen', (tester) async {
    final container = await open(tester);
    await tester.enterText(title(), 'call');
    await tester.pump();

    await tester.tap(find.text('Urgent'));
    await tester.tap(find.text('Work'));
    await tester.pumpAndSettle();
    await tapAction(tester, 'Add');
    await tester.pumpAndSettle();

    final saved = container.read(allTasksProvider).single;
    expect(
      (saved.priority, saved.category),
      (Priority.urgent, TaskCategory.work),
    );
    await settleToast(tester);
  });

  testWidgets('the done key saves', (tester) async {
    final container = await open(tester);

    await tester.enterText(title(), 'call');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(titles(container), ['call']);
    await settleToast(tester);
  });

  testWidgets('changes a task', (tester) async {
    final container = await open(tester, task: _task);
    expect(find.text('Edit task'), findsOneWidget);
    expect(find.text('water'), findsOneWidget);
    expect(find.text('twice'), findsOneWidget);

    await tester.enterText(title(), 'water the plants');
    await tester.pump();
    await tapAction(tester, 'Save');
    await tester.pumpAndSettle();

    expect(titles(container), ['water the plants']);
    expect(find.text('Changes saved'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('deletes the task, with undo', (tester) async {
    final container = await open(tester, task: _task);

    await tapAction(tester, 'Delete');
    await tester.pumpAndSettle();
    expect(titles(container), isEmpty);

    await tester.tap(find.text('Undo'));
    await tester.pump(const Duration(seconds: 1));

    expect(titles(container), ['water']);
    await settleToast(tester);
  });

  testWidgets('asks before losing what was typed', (tester) async {
    final container = await open(tester);
    await tester.enterText(title(), 'call');
    await tester.pump();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.byType(TaskEditorSheet), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();

    expect(find.byType(TaskEditorSheet), findsNothing);
    expect(titles(container), isEmpty);
  });

  testWidgets('saves the reminder turned on', (tester) async {
    final container = await open(tester, task: _task);

    await tapAction(tester, 'Reminder');
    await tester.pumpAndSettle();
    await tapAction(tester, 'Save');
    await tester.pumpAndSettle();

    expect(container.read(allTasksProvider).single.remind, isTrue);
    await settleToast(tester);
  });

  testWidgets('closes at once without changes', (tester) async {
    await open(tester, task: _task);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(TaskEditorSheet), findsNothing);
  });
}
