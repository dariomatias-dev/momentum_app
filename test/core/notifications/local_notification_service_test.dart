import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:momentum/src/core/notifications/local_notification_service.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../helpers/fixed_clock.dart';

class _Plugin extends Mock implements FlutterLocalNotificationsPlugin;

const _channel = NotificationChannel(
  id: 'reminders',
  name: 'Reminders',
  description: 'Habits and tasks',
);

NotificationRequest _once(DateTime at) => NotificationRequest.once(
  payload: const NotificationPayload.task('t'),
  title: 'A task',
  body: 'Today',
  channel: _channel,
  at: at,
);

const _weekly = NotificationRequest.weekly(
  payload: NotificationPayload.habit('h'),
  title: 'Water',
  body: 'Now',
  channel: _channel,
  weekday: DateTime.tuesday,
  minutes: 8 * 60,
);

void main() {
  late _Plugin plugin;
  late List<Invocation> scheduled;
  DidReceiveNotificationResponseCallback? onTap;

  setUpAll(() {
    registerFallbackValue(const InitializationSettings());
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    registerFallbackValue(tz.TZDateTime.utc(2026));
  });

  setUp(() {
    plugin = _Plugin();
    scheduled = [];
    when(
      () => plugin.initialize(
        settings: any(named: 'settings'),
        onDidReceiveNotificationResponse: any(
          named: 'onDidReceiveNotificationResponse',
        ),
      ),
    ).thenAnswer((invocation) async {
      onTap =
          invocation.namedArguments[#onDidReceiveNotificationResponse]
              as DidReceiveNotificationResponseCallback?;
      return true;
    });
    when(plugin.cancelAllPendingNotifications).thenAnswer((_) async {});
    when(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        payload: any(named: 'payload'),
        matchDateTimeComponents: any(named: 'matchDateTimeComponents'),
      ),
    ).thenAnswer((invocation) async => scheduled.add(invocation));
  });

  // testNow is a Tuesday at 10:00.
  LocalNotificationService service({Future<String> Function()? zone}) =>
      LocalNotificationService(
        plugin: plugin,
        clock: fixedClock(),
        localZone: zone ?? () async => 'America/Sao_Paulo',
      );

  Object? argument(Invocation call, String name) =>
      call.namedArguments[Symbol(name)];

  test('schedules in the zone of the device, without exact alarms', () async {
    await service().replaceAll([_once(DateTime(2026, 12, 9, 18, 30))]);

    final call = scheduled.single;
    final date = argument(call, 'scheduledDate')! as tz.TZDateTime;
    expect(date.location.name, 'America/Sao_Paulo');
    expect((date.day, date.hour, date.minute), (9, 18, 30));
    expect(
      argument(call, 'androidScheduleMode'),
      AndroidScheduleMode.inexactAllowWhileIdle,
    );
    expect(argument(call, 'payload'), 'task:t');
    expect(argument(call, 'matchDateTimeComponents'), isNull);
    final details =
        argument(call, 'notificationDetails')! as NotificationDetails;
    expect(details.android!.channelId, 'reminders');
    expect(details.android!.channelName, 'Reminders');
    verify(plugin.cancelAllPendingNotifications).called(1);
  });

  test('a weekly one repeats from the next time it falls', () async {
    await service().replaceAll([_weekly]);

    final date = argument(scheduled.single, 'scheduledDate')! as tz.TZDateTime;
    // Today's time has passed: a week later.
    expect((date.day, date.hour), (15, 8));
    expect(
      argument(scheduled.single, 'matchDateTimeComponents'),
      DateTimeComponents.dayOfWeekAndTime,
    );
  });

  test('leaves out what is already past', () async {
    await service().replaceAll([_once(DateTime(2026, 12, 8, 9))]);

    expect(scheduled, isEmpty);
  });

  test('starts once, and falls back to UTC without a zone', () async {
    final notifications = service(zone: () async => throw Exception('none'));

    await notifications.replaceAll([_once(DateTime(2027))]);
    await notifications.replaceAll([_once(DateTime(2027))]);

    final date = argument(scheduled.first, 'scheduledDate')! as tz.TZDateTime;
    expect(date.location.name, endsWith('UTC'));
    verify(
      () => plugin.initialize(
        settings: any(named: 'settings'),
        onDidReceiveNotificationResponse: any(
          named: 'onDidReceiveNotificationResponse',
        ),
      ),
    ).called(1);
  });

  NotificationResponse response(String payload) => NotificationResponse(
    notificationResponseType: NotificationResponseType.selectedNotification,
    payload: payload,
  );

  test('tells what the launching and the tapped ones are about', () async {
    when(plugin.getNotificationAppLaunchDetails).thenAnswer(
      (_) async => NotificationAppLaunchDetails(
        true,
        notificationResponse: response('habit:h'),
      ),
    );
    final opened = <NotificationPayload>[];
    final notifications = service();

    await notifications.listen(opened.add);
    onTap!(response('summary'));
    onTap!(response('unknown'));
    await notifications.listen(opened.add);

    expect(opened, const [
      NotificationPayload.habit('h'),
      NotificationPayload.summary(),
    ]);
  });

  test('a failed start is tried again', () async {
    var fail = true;
    when(
      () => plugin.initialize(
        settings: any(named: 'settings'),
        onDidReceiveNotificationResponse: any(
          named: 'onDidReceiveNotificationResponse',
        ),
      ),
    ).thenAnswer((_) async {
      if (fail) throw Exception('no plugin');
      return true;
    });
    final notifications = service();

    await expectLater(notifications.replaceAll([]), throwsException);
    fail = false;
    await notifications.replaceAll([]);

    verify(plugin.cancelAllPendingNotifications).called(1);
  });

  test('a platform without notifications ignores them', () async {
    await const NoopNotificationService().replaceAll([_weekly]);
    await const NoopNotificationService().listen((_) {});
  });
}
