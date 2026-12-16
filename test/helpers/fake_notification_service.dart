import 'package:momentum/src/core/notifications/notification_service.dart';

/// Keeps what was asked to be scheduled.
class FakeNotificationService implements NotificationService {
  /// Every list scheduled, in order.
  final calls = <List<NotificationRequest>>[];

  @override
  Future<void> replaceAll(List<NotificationRequest> requests) async =>
      calls.add(requests);
}
