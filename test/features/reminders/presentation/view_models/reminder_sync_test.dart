import 'dart:ui';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/reminders/presentation/view_models/reminder_sync.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fake_notification_service.dart';
import '../../../../helpers/fixed_clock.dart';

final DateTime _tomorrow = Dates.addDays(Dates.dayOf(testNow), 1);

final _habit = Habit(
  id: 'h',
  name: 'Water',
  createdAt: testNow,
  weekdays: const {DateTime.monday},
  target: 8,
  unit: 'glasses',
  reminder: 8 * 60,
);

Task _task(String id, {int? time}) => Task(
  id: id,
  title: id,
  createdAt: testNow,
  due: _tomorrow,
  time: time,
  remind: true,
);

void main() {
  late FakeNotificationService notifications;

  ProviderContainer start(FakeAsync async, {bool on = true}) {
    notifications = FakeNotificationService();
    final container = ProviderContainer(
      overrides: [
        ...appDataOverrides(
          tasks: [_task('a'), _task('b', time: 600)],
          habits: [_habit],
        ),
        notificationServiceProvider.overrideWithValue(notifications),
        reminderTextsProvider.overrideWithValue(
          () => lookupAppLocalizations(const Locale('en')),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(reminderSyncProvider, (_, _) {});
    if (on) {
      container
          .read(settingsViewModelProvider.notifier)
          .setNotifications(value: true);
    }
    async.elapse(const Duration(seconds: 1));
    return container;
  }

  test('schedules what the data asks for, written for the user', () {
    fakeAsync((async) {
      start(async);
      final sent = notifications.calls.last;

      expect(
        [for (final r in sent) (r.payload, r.title, r.body, r.channel.name)],
        [
          (
            const NotificationPayload.habit('h'),
            'Water',
            "Today's goal: 8 glasses",
            'Reminders',
          ),
          (
            const NotificationPayload.task('a'),
            'a',
            'Task for today',
            'Reminders',
          ),
          (
            const NotificationPayload.task('b'),
            'b',
            'Task due now',
            'Reminders',
          ),
          (
            const NotificationPayload.summary(),
            'Your week on Momentum',
            'See your score, your best day and your strongest habit.',
            'Weekly summary',
          ),
        ],
      );
      expect((sent.first as WeeklyNotification).weekday, DateTime.monday);
      expect(
        (sent[2] as OnceNotification).at,
        _tomorrow.add(const Duration(hours: 10)),
      );
    });
  });

  test('a burst of changes schedules once', () {
    fakeAsync((async) {
      final container = start(async);
      final before = notifications.calls.length;
      final habits = container.read(habitsViewModelProvider.notifier);

      for (var change = 0; change < 10; change++) {
        habits.add(_habit.copyWith(id: '$change', reminder: null));
        async.elapse(const Duration(milliseconds: 30));
      }
      expect(notifications.calls, hasLength(before));
      async.elapse(const Duration(milliseconds: 600));

      expect(notifications.calls, hasLength(before + 1));
    });
  });

  test('with notifications off nothing is left scheduled', () {
    fakeAsync((async) {
      start(async, on: false);

      expect(notifications.calls.single, isEmpty);
    });
  });

  test('nothing is scheduled after being closed', () {
    fakeAsync((async) {
      final container = start(async);
      final before = notifications.calls.length;
      container.read(habitsViewModelProvider.notifier).remove('h');
      container.dispose();
      async.elapse(const Duration(seconds: 1));

      expect(notifications.calls, hasLength(before));
    });
  });
}
