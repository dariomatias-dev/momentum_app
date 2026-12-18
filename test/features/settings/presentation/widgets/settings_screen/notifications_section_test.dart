import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/features/settings/presentation/view_models/notification_permission_view_model.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/notifications_section.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fake_notification_permission_service.dart';
import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/settle_toast.dart';

void main() {
  late FakeNotificationPermissionService service;

  Future<ProviderContainer> pump(
    WidgetTester tester, {
    NotificationPermissionStatus status = NotificationPermissionStatus.granted,
    bool on = false,
  }) async {
    service = FakeNotificationPermissionService(status);
    await pumpApp(
      tester,
      const Scaffold(body: NotificationsSection()),
      overrides: [
        ...appDataOverrides(),
        notificationPermissionServiceProvider.overrideWithValue(service),
      ],
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(NotificationsSection)),
    );
    if (on) {
      container
          .read(settingsViewModelProvider.notifier)
          .setNotifications(value: true);
    }
    await container
        .read(notificationPermissionViewModelProvider.notifier)
        .refresh();
    await tester.pumpAndSettle();
    return container;
  }

  SwitchTile tile(WidgetTester tester, String title) =>
      tester.widget<SwitchTile>(find.widgetWithText(SwitchTile, title));

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('turns the reminders and then the summary on and off', (
    tester,
  ) async {
    final container = await pump(tester);
    expect(tile(tester, 'Weekly summary').onChanged, isNull);

    await tap(tester, 'Reminders');
    expect(container.read(settingsViewModelProvider).notifications, isTrue);
    await settleToast(tester);

    final before = container.read(settingsViewModelProvider).weeklySummary;
    await tap(tester, 'Weekly summary');
    expect(
      container.read(settingsViewModelProvider).weeklySummary,
      isNot(before),
    );

    await tap(tester, 'Reminders');
    expect(container.read(settingsViewModelProvider).notifications, isFalse);
  });

  testWidgets('warns when reminders are on but blocked', (tester) async {
    await pump(
      tester,
      status: NotificationPermissionStatus.permanentlyDenied,
      on: true,
    );
    expect(
      find.text('Reminders will not show. Tap to open the settings.'),
      findsOneWidget,
    );

    await tap(tester, 'Notifications are blocked by the system');
    await tap(tester, 'Open settings');

    expect(service.settingsOpened, 1);
  });

  testWidgets('offers to allow when the system can still ask', (tester) async {
    await pump(tester, status: NotificationPermissionStatus.denied, on: true);

    expect(find.text('Reminders will not show. Tap to allow.'), findsOneWidget);
  });

  testWidgets('no warning while reminders are off', (tester) async {
    await pump(tester, status: NotificationPermissionStatus.permanentlyDenied);

    expect(find.text('Notifications are blocked by the system'), findsNothing);
  });
}
