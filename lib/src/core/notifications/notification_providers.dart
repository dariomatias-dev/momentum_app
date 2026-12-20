import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/notifications/local_notification_service.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_providers.g.dart';

/// Whether this device can ring a reminder at all. The web and the desktop
/// can't, so they offer none.
@Riverpod(keepAlive: true)
bool remindersSupported(Ref ref) =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// The notifications of the device, where there are any.
@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) =>
    ref.watch(remindersSupportedProvider)
    ? LocalNotificationService(clock: ref.watch(clockProvider))
    : const NoopNotificationService();
