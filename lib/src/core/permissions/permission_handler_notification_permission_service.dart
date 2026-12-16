import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/permissions/notification_permission_service.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:permission_handler/permission_handler.dart';

/// [NotificationPermissionService] over `permission_handler`, on Android and
/// iOS.
class PermissionHandlerNotificationPermissionService
    implements NotificationPermissionService {
  /// The system permission; the parameters stand in for it in tests.
  const new({this._platform, this._status, this._request, this._openSettings});

  final TargetPlatform? _platform;
  final Future<PermissionStatus> Function()? _status;
  final Future<PermissionStatus> Function()? _request;
  final Future<bool> Function()? _openSettings;

  bool get _supported => switch (_platform ?? defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => !kIsWeb,
    _ => false,
  };

  @override
  Future<NotificationPermissionStatus> check() async {
    if (!_supported) return NotificationPermissionStatus.notApplicable;
    return _read(await (_status?.call() ?? Permission.notification.status));
  }

  @override
  Future<NotificationPermissionStatus> request() async {
    final current = await check();
    if (current != NotificationPermissionStatus.denied) return current;
    return _read(await (_request?.call() ?? Permission.notification.request()));
  }

  @override
  Future<void> openSystemSettings() async {
    await (_openSettings?.call() ?? openAppSettings());
  }

  static NotificationPermissionStatus _read(PermissionStatus status) {
    if (status.isGranted || status.isLimited || status.isProvisional) {
      return NotificationPermissionStatus.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return NotificationPermissionStatus.permanentlyDenied;
    }
    return NotificationPermissionStatus.denied;
  }
}
