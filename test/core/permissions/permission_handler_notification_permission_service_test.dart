import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_handler_notification_permission_service.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  var asked = 0;
  var opened = 0;

  PermissionHandlerNotificationPermissionService service({
    PermissionStatus status = PermissionStatus.denied,
    PermissionStatus answer = PermissionStatus.granted,
    TargetPlatform platform = TargetPlatform.android,
  }) {
    asked = 0;
    opened = 0;
    return PermissionHandlerNotificationPermissionService(
      platform: platform,
      status: () async => status,
      request: () async {
        asked++;
        return answer;
      },
      openSettings: () async => ++opened > 0,
    );
  }

  test('reads what the system says as one of its states', () async {
    for (final (from, to) in [
      (PermissionStatus.granted, NotificationPermissionStatus.granted),
      (PermissionStatus.limited, NotificationPermissionStatus.granted),
      (PermissionStatus.provisional, NotificationPermissionStatus.granted),
      (PermissionStatus.denied, NotificationPermissionStatus.denied),
      (
        PermissionStatus.permanentlyDenied,
        NotificationPermissionStatus.permanentlyDenied,
      ),
      (
        PermissionStatus.restricted,
        NotificationPermissionStatus.permanentlyDenied,
      ),
    ]) {
      expect(await service(status: from).check(), to, reason: '$from');
    }
  });

  test('asks only while the system can still prompt', () async {
    expect(await service().request(), NotificationPermissionStatus.granted);
    expect(asked, 1);

    final blocked = service(status: PermissionStatus.permanentlyDenied);
    expect(
      await blocked.request(),
      NotificationPermissionStatus.permanentlyDenied,
    );
    expect(asked, 0);
  });

  test('there is nothing to ask outside phones', () async {
    final desktop = service(platform: TargetPlatform.macOS);

    expect(await desktop.check(), NotificationPermissionStatus.notApplicable);
    expect(await desktop.request(), NotificationPermissionStatus.notApplicable);
    expect(asked, 0);
  });

  test('opens the settings of the app', () async {
    await service().openSystemSettings();

    expect(opened, 1);
  });

  test('only a granted or absent permission allows notifications', () {
    expect(
      [for (final s in NotificationPermissionStatus.values) s.allowed],
      [true, false, false, true],
    );
  });
}
