import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// [NotificationService] over the notifications of Android and iOS.
///
/// Alarms are inexact: a reminder may come a few minutes late, and no special
/// permission is needed.
class LocalNotificationService implements NotificationService {
  /// Schedules through [plugin], by the time of [clock] in the zone that
  /// [localZone] names.
  new({
    required this._clock,
    FlutterLocalNotificationsPlugin? plugin,
    Future<String> Function()? localZone,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
       _localZone = localZone ?? _deviceZone;

  /// The icon of the status bar, a native resource.
  static const icon = 'ic_notification';

  final FlutterLocalNotificationsPlugin _plugin;
  final Clock _clock;
  final Future<String> Function() _localZone;
  Future<tz.Location>? _ready;

  static Future<String> _deviceZone() async =>
      (await FlutterTimezone.getLocalTimezone()).identifier;

  Future<tz.Location> _start() async {
    tzdata.initializeTimeZones();
    tz.Location location;
    try {
      location = tz.getLocation(await _localZone());
    } on Object {
      // Late by the offset is better than no reminder at all.
      location = tz.UTC;
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings(icon),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    return location;
  }

  @override
  Future<void> replaceAll(List<NotificationRequest> requests) async {
    final zone = await (_ready ??= _start());
    await _plugin.cancelAllPendingNotifications();
    final wall = _clock();
    final now = tz.TZDateTime(
      zone,
      wall.year,
      wall.month,
      wall.day,
      wall.hour,
      wall.minute,
      wall.second,
    );

    var id = 0;
    for (final request in requests) {
      final (date, repeats) = switch (request) {
        OnceNotification(:final at) => (
          tz.TZDateTime(zone, at.year, at.month, at.day, at.hour, at.minute),
          null,
        ),
        WeeklyNotification(:final weekday, :final minutes) => (
          _next(now, weekday, minutes),
          DateTimeComponents.dayOfWeekAndTime,
        ),
      };
      if (!date.isAfter(now)) continue;
      await _plugin.zonedSchedule(
        id: ++id,
        scheduledDate: date,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            request.channel.id,
            request.channel.name,
            channelDescription: request.channel.description,
            importance: Importance.high,
            priority: Priority.high,
            icon: icon,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: request.title,
        body: request.body,
        payload: request.payload.encode(),
        matchDateTimeComponents: repeats,
      );
    }
  }

  // The first moment after [now] on [weekday] at [minutes].
  static tz.TZDateTime _next(tz.TZDateTime now, int weekday, int minutes) {
    for (var ahead = 0; ; ahead++) {
      // Built from the date, so a change of offset keeps the wall time.
      final day = tz.TZDateTime(
        now.location,
        now.year,
        now.month,
        now.day + ahead,
        minutes ~/ 60,
        minutes % 60,
      );
      if (day.weekday == weekday && day.isAfter(now)) return day;
    }
  }
}
