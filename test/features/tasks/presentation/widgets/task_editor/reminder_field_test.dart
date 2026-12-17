import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/reminder_field.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fake_notification_permission_service.dart';
import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/settle_toast.dart';

void main() {
  late List<bool> told;

  Future<void> pump(
    WidgetTester tester, {
    bool remind = false,
    bool hasDay = true,
    int? time,
    NotificationPermissionStatus status = NotificationPermissionStatus.granted,
  }) {
    told = [];
    return pumpApp(
      tester,
      Scaffold(
        body: ReminderField(
          remind: remind,
          hasDay: hasDay,
          time: time,
          onChanged: told.add,
        ),
      ),
      overrides: [
        ...appDataOverrides(),
        notificationPermissionServiceProvider.overrideWithValue(
          FakeNotificationPermissionService(status),
        ),
      ],
    );
  }

  testWidgets('says when it will ring', (tester) async {
    await pump(tester);
    expect(find.text('At 09:00 on the day'), findsOneWidget);

    await pump(tester, time: 18 * 60 + 30);
    expect(find.text('At 18:30'), findsOneWidget);
  });

  testWidgets('needs a day first', (tester) async {
    await pump(tester, hasDay: false);

    expect(find.text('Set a date first'), findsOneWidget);
    expect(
      tester.widget<SwitchTile>(find.byType(SwitchTile)).onChanged,
      isNull,
    );
  });

  testWidgets('turns on once notifications are ready', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Reminder'));
    await tester.pumpAndSettle();

    expect(told, [true]);
    await settleToast(tester);
  });

  testWidgets('stays off when they are not', (tester) async {
    await pump(tester, status: NotificationPermissionStatus.denied);

    await tester.tap(find.text('Reminder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();

    expect(told, isEmpty);
  });

  testWidgets('turning off asks nothing', (tester) async {
    await pump(
      tester,
      remind: true,
      status: NotificationPermissionStatus.permanentlyDenied,
    );

    await tester.tap(find.text('Reminder'));
    await tester.pumpAndSettle();

    expect(told, [false]);
  });
}
