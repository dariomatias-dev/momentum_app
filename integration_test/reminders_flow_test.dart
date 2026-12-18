import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import 'helpers/app_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reminders are scheduled on the device and cleared', (
    tester,
  ) async {
    // The device schedules for real.
    final container = await launchApp(tester);
    final plugin = FlutterLocalNotificationsPlugin();
    addTearDown(plugin.cancelAllPendingNotifications);

    Future<List<String?>> pending() async => [
      for (final request in await plugin.pendingNotificationRequests())
        request.payload,
    ];

    await tester.create('Nova tarefa');
    await tester.tapOn(find.widgetWithText(ChoiceChip, 'Amanhã'));
    await tester.tapOn(find.text('Lembrete'));
    await tester.tapOn(find.text('Continuar'));
    await tester.ensureVisible(find.byType(TextField).first);
    await tester.settle();
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.settle();

    container
        .read(habitsViewModelProvider.notifier)
        .add(
          Habit(
            id: 'h',
            name: 'Beber água',
            createdAt: DateTime.now(),
            weekdays: const {DateTime.monday},
            reminder: 8 * 60,
          ),
        );
    await tester.settle();

    final task = container.read(tasksViewModelProvider).single;
    expect(
      await pending(),
      unorderedEquals(['task:${task.id}', 'habit:h', 'summary']),
      reason: 'what each scheduled notification is about',
    );

    await tester.tapOn(find.byTooltip('Ajustes'));
    await tester.tapInScreen(SettingsScreen, find.text('Lembretes'));

    expect(await pending(), isEmpty);
  });
}
