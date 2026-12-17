import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/reminder_field.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fake_notification_permission_service.dart';
import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/settle_toast.dart';

void main() {
  late List<int?> told;

  Future<void> pump(
    WidgetTester tester, {
    int? time,
    NotificationPermissionStatus status = NotificationPermissionStatus.granted,
  }) {
    told = [];
    return pumpApp(
      tester,
      Scaffold(
        body: ReminderField(time: time, onChanged: told.add),
      ),
      overrides: [
        ...appDataOverrides(),
        notificationPermissionServiceProvider.overrideWithValue(
          FakeNotificationPermissionService(status),
        ),
      ],
    );
  }

  Future<void> pick(WidgetTester tester) async {
    await tester.tap(find.text('Reminder time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the time, or that there is none', (tester) async {
    await pump(tester);
    expect(find.text('No reminder'), findsOneWidget);

    await pump(tester, time: 7 * 60 + 5);
    expect(find.text('07:05'), findsOneWidget);
  });

  testWidgets('a time is kept once notifications are ready', (tester) async {
    await pump(tester);

    await pick(tester);

    expect(told, [8 * 60]);
    await settleToast(tester);
  });

  testWidgets('no time is kept without them', (tester) async {
    await pump(tester, status: NotificationPermissionStatus.denied);

    await pick(tester);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();

    expect(told, isEmpty);
  });

  testWidgets('a dismissed picker changes nothing', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Reminder time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(told, isEmpty);
  });

  testWidgets('the time can be removed', (tester) async {
    await pump(tester, time: 60);

    await tester.tap(find.byTooltip('Remove reminder'));
    await tester.pumpAndSettle();

    expect(told, [null]);
    expect(find.byType(PickerTile), findsOneWidget);
  });
}
