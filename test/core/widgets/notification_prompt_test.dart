import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/core/widgets/notification_permission_watcher.dart';
import 'package:momentum/src/core/widgets/notification_prompt.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import '../../helpers/app_data_overrides.dart';
import '../../helpers/fake_notification_permission_service.dart';
import '../../helpers/pump_app.dart';
import '../../helpers/settle_toast.dart';
import '../../helpers/use_window.dart';

void main() {
  late FakeNotificationPermissionService service;
  late bool? ready;

  Future<ProviderContainer> pump(
    WidgetTester tester,
    NotificationPermissionStatus status, {
    NotificationPermissionStatus answer = NotificationPermissionStatus.granted,
  }) async {
    useWindow(tester);
    ready = null;
    service = FakeNotificationPermissionService(status)..answer = answer;
    await pumpApp(
      tester,
      NotificationPermissionWatcher(
        child: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async => ready = await ensureNotifications(context),
              child: const Icon(Icons.add),
            ),
          ),
        ),
      ),
      overrides: [
        ...appDataOverrides(),
        notificationPermissionServiceProvider.overrideWithValue(service),
      ],
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(NotificationPermissionWatcher)),
    );
  }

  bool reminders(ProviderContainer container) =>
      container.read(settingsViewModelProvider).notifications;

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  void comeBack(WidgetTester tester) {
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
  }

  testWidgets('explains before the system asks', (tester) async {
    final container = await pump(tester, NotificationPermissionStatus.denied);
    expect(find.text('Get reminders?'), findsOneWidget);

    await tap(tester, 'Continue');

    expect(ready, isTrue);
    expect(reminders(container), isTrue);
    expect(find.text('Notifications turned on'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('"Not now" leaves everything as it was', (tester) async {
    final container = await pump(tester, NotificationPermissionStatus.denied);

    await tap(tester, 'Not now');

    expect(ready, isFalse);
    expect(service.prompts, 0);
    expect(reminders(container), isFalse);
  });

  testWidgets('a refusal offers to try again', (tester) async {
    await pump(
      tester,
      NotificationPermissionStatus.denied,
      answer: NotificationPermissionStatus.denied,
    );
    await tap(tester, 'Continue');
    expect(
      find.text('Without permission, reminders will not show'),
      findsOneWidget,
    );

    await tap(tester, 'Try again');
    expect(find.text('Get reminders?'), findsOneWidget);
    await tap(tester, 'Not now');
    await settleToast(tester);
  });

  testWidgets('blocked: the settings, and reminders on the return', (
    tester,
  ) async {
    final container = await pump(
      tester,
      NotificationPermissionStatus.permanentlyDenied,
    );
    expect(find.text('Notifications are blocked'), findsOneWidget);
    await tap(tester, 'Open settings');
    expect(ready, isFalse);
    expect(service.settingsOpened, 1);

    service.status = NotificationPermissionStatus.granted;
    comeBack(tester);
    await tester.pumpAndSettle();

    expect(reminders(container), isTrue);
    expect(find.text('Notifications turned on'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('coming back still blocked says so', (tester) async {
    await pump(tester, NotificationPermissionStatus.permanentlyDenied);
    await tap(tester, 'Open settings');

    comeBack(tester);
    await tester.pumpAndSettle();

    expect(find.text('Notifications are still blocked'), findsOneWidget);
    await settleToast(tester);
  });
}
