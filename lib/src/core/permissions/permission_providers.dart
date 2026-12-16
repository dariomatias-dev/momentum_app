import 'package:momentum/src/core/permissions/notification_permission_service.dart';
import 'package:momentum/src/core/permissions/permission_handler_notification_permission_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'permission_providers.g.dart';

/// The permission to send notifications.
@Riverpod(keepAlive: true)
NotificationPermissionService notificationPermissionService(Ref ref) =>
    const PermissionHandlerNotificationPermissionService();
