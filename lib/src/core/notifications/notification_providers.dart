import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/notifications/local_notification_service.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_providers.g.dart';

/// The notifications of the device, where there are any.
@Riverpod(keepAlive: true)
NotificationService notificationService(Ref ref) =>
    switch (defaultTargetPlatform) {
      TargetPlatform.android || TargetPlatform.iOS when !kIsWeb =>
        LocalNotificationService(clock: ref.watch(clockProvider)),
      _ => const NoopNotificationService(),
    };
