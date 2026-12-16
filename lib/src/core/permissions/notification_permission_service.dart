import 'package:momentum/src/core/permissions/notification_permission_status.dart';

/// Reads and asks for the permission to send notifications.
abstract interface class NotificationPermissionService {
  /// The current status, without prompting.
  Future<NotificationPermissionStatus> check();

  /// Prompts the user while the system still can; otherwise gives the current
  /// status.
  Future<NotificationPermissionStatus> request();

  /// Opens the page of the app in the system settings.
  Future<void> openSystemSettings();
}
