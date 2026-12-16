import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';

part 'notification_service.freezed.dart';

/// The group a notification belongs to in the system settings.
@freezed
abstract class NotificationChannel with _$NotificationChannel {
  /// A channel, named in the language of the user.
  const factory({
    required String id,
    required String name,
    required String description,
  }) = _NotificationChannel;
}

/// A notification to be scheduled, already written.
@freezed
sealed class NotificationRequest with _$NotificationRequest {
  /// Once, at a moment of the local time.
  const factory once({
    required NotificationPayload payload,
    required String title,
    required String body,
    required NotificationChannel channel,
    required DateTime at,
  }) = OnceNotification;

  /// Every week on [weekday], at [minutes] after midnight.
  const factory weekly({
    required NotificationPayload payload,
    required String title,
    required String body,
    required NotificationChannel channel,
    required int weekday,
    required int minutes,
  }) = WeeklyNotification;
}

/// Schedules the notifications of the device.
abstract interface class NotificationService {
  /// Replaces every pending notification with [requests].
  Future<void> replaceAll(List<NotificationRequest> requests);

  /// Tells [onOpen] what each tapped notification is about, starting with the
  /// one that opened the app, when one did.
  Future<void> listen(void Function(NotificationPayload payload) onOpen);
}

/// For platforms without notifications.
class NoopNotificationService implements NotificationService {
  /// A service that does nothing.
  const new();

  @override
  Future<void> replaceAll(List<NotificationRequest> requests) async {}

  @override
  Future<void> listen(
    void Function(NotificationPayload payload) onOpen,
  ) async {}
}
