import 'package:momentum/src/core/permissions/notification_permission_service.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';

/// The notification permission in memory.
class FakeNotificationPermissionService
    implements NotificationPermissionService {
  /// A permission at [status].
  new([this.status = NotificationPermissionStatus.denied]);

  /// What the system says now.
  NotificationPermissionStatus status;

  /// What the user answers when prompted.
  NotificationPermissionStatus answer = NotificationPermissionStatus.granted;

  /// Times the user was prompted.
  int prompts = 0;

  /// Times the system settings were opened.
  int settingsOpened = 0;

  @override
  Future<NotificationPermissionStatus> check() async => status;

  @override
  Future<NotificationPermissionStatus> request() async {
    if (status != NotificationPermissionStatus.denied) return status;
    prompts++;
    return status = answer;
  }

  @override
  Future<void> openSystemSettings() async => settingsOpened++;
}
