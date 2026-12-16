import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/features/settings/presentation/view_models/notification_permission_view_model.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fake_notification_permission_service.dart';

void main() {
  late FakeNotificationPermissionService service;
  late ProviderContainer container;
  var explained = 0;

  NotificationPermissionViewModel open(
    NotificationPermissionStatus status, {
    NotificationPermissionStatus answer = NotificationPermissionStatus.granted,
  }) {
    explained = 0;
    service = FakeNotificationPermissionService(status)..answer = answer;
    container = ProviderContainer(
      overrides: [
        ...appDataOverrides(),
        notificationPermissionServiceProvider.overrideWithValue(service),
      ],
    );
    addTearDown(container.dispose);
    return container.read(notificationPermissionViewModelProvider.notifier);
  }

  bool reminders() => container.read(settingsViewModelProvider).notifications;

  NotificationPermissionStatus shown() =>
      container.read(notificationPermissionViewModelProvider);

  Future<NotificationSetup> ensure(
    NotificationPermissionViewModel permission, {
    bool accept = true,
  }) => permission.ensureNotifications(
    explain: () async {
      explained++;
      return accept;
    },
  );

  test('not asked yet: explains, prompts and turns reminders on', () async {
    final permission = open(NotificationPermissionStatus.denied);

    expect(await ensure(permission), NotificationSetup.turnedOn);
    expect(explained, 1);
    expect(service.prompts, 1);
    expect(reminders(), isTrue);
    expect(shown(), NotificationPermissionStatus.granted);
  });

  test('putting it off skips the system prompt', () async {
    final permission = open(NotificationPermissionStatus.denied);

    expect(await ensure(permission, accept: false), NotificationSetup.declined);
    expect(service.prompts, 0);
    expect(reminders(), isFalse);
  });

  test('refused at the prompt keeps reminders off', () async {
    final permission = open(
      NotificationPermissionStatus.denied,
      answer: NotificationPermissionStatus.denied,
    );

    expect(await ensure(permission), NotificationSetup.denied);
    expect(reminders(), isFalse);
  });

  test('blocked: the system settings, and reminders on the return', () async {
    final permission = open(NotificationPermissionStatus.permanentlyDenied);

    expect(await ensure(permission), NotificationSetup.blocked);
    expect(explained, 0);
    await permission.openSystemSettings();
    expect(service.settingsOpened, 1);

    service.status = NotificationPermissionStatus.granted;
    expect(await permission.resume(), NotificationSetup.turnedOn);
    expect(reminders(), isTrue);
    // The trip is over: the next return says nothing.
    expect(await permission.resume(), isNull);
  });

  test('coming back still blocked says so', () async {
    final permission = open(NotificationPermissionStatus.permanentlyDenied);
    await permission.openSystemSettings();

    expect(await permission.resume(), NotificationSetup.blocked);
    expect(reminders(), isFalse);
  });

  test('a permission changed outside is seen on the return', () async {
    final permission = open(NotificationPermissionStatus.permanentlyDenied);
    await permission.refresh();
    expect(shown().allowed, isFalse);

    service.status = NotificationPermissionStatus.granted;
    expect(await permission.resume(), isNull);
    expect(shown().allowed, isTrue);
    expect(reminders(), isFalse);
  });

  test('with reminders already on there is nothing to announce', () async {
    final permission = open(NotificationPermissionStatus.granted);
    container
        .read(settingsViewModelProvider.notifier)
        .setNotifications(value: true);

    expect(await ensure(permission), NotificationSetup.alreadyOn);
  });

  test('a permission that cannot be read keeps the last one', () async {
    final permission = open(NotificationPermissionStatus.permanentlyDenied);
    await permission.refresh();
    service.failure = Exception('no plugin');

    expect(
      await permission.refresh(),
      NotificationPermissionStatus.permanentlyDenied,
    );
  });
}
