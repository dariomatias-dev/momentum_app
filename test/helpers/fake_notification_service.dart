import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';

/// Keeps what was asked to be scheduled.
class FakeNotificationService implements NotificationService {
  /// Every list scheduled, in order.
  final calls = <List<NotificationRequest>>[];

  @override
  Future<void> replaceAll(List<NotificationRequest> requests) async =>
      calls.add(requests);

  /// The notification that opened the app, when one did.
  NotificationPayload? launchedBy;

  void Function(NotificationPayload payload)? _onOpen;

  /// The user tapping a notification about [payload].
  void tap(NotificationPayload payload) => _onOpen?.call(payload);

  @override
  Future<void> listen(void Function(NotificationPayload payload) onOpen) async {
    _onOpen = onOpen;
    if (launchedBy case final payload?) onOpen(payload);
  }
}
