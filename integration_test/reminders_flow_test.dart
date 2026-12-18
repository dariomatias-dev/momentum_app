import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../test/helpers/fake_key_value_storage.dart';
import '../test/helpers/fake_notification_permission_service.dart';

// Some shapes never stop moving, so fixed frames instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('reminders are scheduled on the device and cleared', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    // The device schedules for real; only the system prompt is stood in.
    final container = await bootstrap(
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(NativeDatabase.memory());
          ref.onDispose(database.close);
          return database;
        }),
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
        notificationPermissionServiceProvider.overrideWithValue(
          FakeNotificationPermissionService(),
        ),
      ],
    );
    addTearDown(container.dispose);
    final plugin = FlutterLocalNotificationsPlugin();
    addTearDown(plugin.cancelAllPendingNotifications);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await _settle(tester);

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await _settle(tester);
      await tester.tap(finder);
      await _settle(tester);
    }

    Future<List<String?>> pending() async => [
      for (final request in await plugin.pendingNotificationRequests())
        request.payload,
    ];

    await tap(find.byTooltip('Criar'));
    // The floating button on phones, the rail on wide screens.
    await tap(find.text('Nova tarefa'));
    await tap(find.widgetWithText(ChoiceChip, 'Amanhã'));
    await tap(find.text('Lembrete'));
    await tap(find.text('Continuar'));
    await tester.ensureVisible(find.byType(TextField).first);
    await _settle(tester);
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);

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
    await _settle(tester);

    final task = container.read(tasksViewModelProvider).single;
    expect(
      await pending(),
      unorderedEquals(['task:${task.id}', 'habit:h', 'summary']),
      reason: 'what each scheduled notification is about',
    );

    await tap(find.byTooltip('Ajustes'));
    await tester.scrollUntilVisible(
      find.text('Lembretes'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(SettingsScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tap(find.text('Lembretes'));

    expect(await pending(), isEmpty);
  });
}
