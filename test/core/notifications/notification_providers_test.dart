import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/notifications/local_notification_service.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';

void main() {
  test('only phones schedule notifications', () {
    for (final (platform, matcher) in [
      (TargetPlatform.android, isA<LocalNotificationService>()),
      (TargetPlatform.iOS, isA<LocalNotificationService>()),
      (TargetPlatform.linux, isA<NoopNotificationService>()),
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(notificationServiceProvider), matcher);
      debugDefaultTargetPlatformOverride = null;
    }
  });

  test('the web and the desktop offer no reminder', () {
    for (final (platform, supported) in [
      (TargetPlatform.android, true),
      (TargetPlatform.iOS, true),
      (TargetPlatform.macOS, false),
      (TargetPlatform.windows, false),
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(remindersSupportedProvider), supported);
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
