import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/notifications/notification_service.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/utils/write_queue.dart';
import 'package:momentum/src/features/reminders/domain/reminder.dart';
import 'package:momentum/src/features/reminders/domain/reminder_planner.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reminder_sync.g.dart';

/// The texts of the language of the device, read each time: there is no
/// widget to take them from.
@Riverpod(keepAlive: true)
AppLocalizations Function() reminderTexts(Ref ref) =>
    () => lookupAppLocalizations(
      resolveAppLocale(
        WidgetsBinding.instance.platformDispatcher.locales,
        AppLocalizations.supportedLocales,
      ),
    );

/// Keeps the scheduled notifications in step with the tasks, the habits and
/// the settings. A burst of changes schedules once.
@Riverpod(keepAlive: true)
class ReminderSync extends _$ReminderSync {
  /// How long the changes must rest.
  static const debounce = Duration(milliseconds: 600);

  late final _runs = WriteQueue(ref.read(errorReporterProvider));
  Timer? _pending;

  @override
  void build() {
    ref
      ..onDispose(() => _pending?.cancel())
      // Nothing before the data is in, or the pending ones would be cleared.
      ..listen(appDataProvider, (_, data) {
        if (!data.hasValue) return;
        ref
          ..listen(allTasksProvider, (_, _) => _schedule())
          ..listen(allHabitsProvider, (_, _) => _schedule())
          ..listen(currentSettingsProvider, (_, _) => _schedule());
        _schedule();
      }, fireImmediately: true);
  }

  void _schedule() {
    _pending?.cancel();
    _pending = Timer(
      debounce,
      () => _runs.add(_apply, context: 'Scheduling reminders'),
    );
  }

  Future<void> _apply() {
    final l10n = ref.read(reminderTextsProvider)();
    final reminders = ReminderPlanner.plan(
      ref.read(allTasksProvider),
      ref.read(allHabitsProvider),
      ref.read(currentSettingsProvider),
      ref.read(clockProvider)(),
    );
    return ref.read(notificationServiceProvider).replaceAll([
      for (final reminder in reminders) _write(reminder, l10n),
    ]);
  }

  NotificationRequest _write(Reminder reminder, AppLocalizations l10n) {
    final channel = NotificationChannel(
      id: 'reminders',
      name: l10n.notificationChannelName,
      description: l10n.notificationChannelDescription,
    );
    return switch (reminder) {
      HabitReminder(:final habit, :final weekday, :final minutes) =>
        NotificationRequest.weekly(
          payload: NotificationPayload.habit(habit.id),
          title: habit.name,
          body: habit.isCounter
              ? l10n.notificationHabitGoal(
                  '${habit.target}'
                  '${habit.unit.isEmpty ? '' : ' ${habit.unit}'}',
                )
              : l10n.notificationHabitBody,
          channel: channel,
          weekday: weekday,
          minutes: minutes,
        ),
      TaskReminder(:final task, :final at) => NotificationRequest.once(
        payload: NotificationPayload.task(task.id),
        title: task.title,
        body: task.time == null
            ? l10n.notificationTaskToday
            : l10n.notificationTaskNow,
        channel: channel,
        at: at,
      ),
      SummaryReminder(:final weekday, :final minutes) =>
        NotificationRequest.weekly(
          payload: const NotificationPayload.summary(),
          title: l10n.notificationSummaryTitle,
          body: l10n.notificationSummaryBody,
          channel: NotificationChannel(
            id: 'summary',
            name: l10n.notificationSummaryChannelName,
            description: l10n.notificationSummaryChannelDescription,
          ),
          weekday: weekday,
          minutes: minutes,
        ),
    };
  }
}
