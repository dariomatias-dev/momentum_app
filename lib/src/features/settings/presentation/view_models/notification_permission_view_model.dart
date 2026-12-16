import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_permission_view_model.g.dart';

/// How an attempt to get reminders ready ended.
enum NotificationSetup {
  /// Reminders were just turned on.
  turnedOn,

  /// Reminders were on and can be delivered.
  alreadyOn,

  /// The user put it off before the system asked.
  declined,

  /// The user refused at the system prompt.
  denied,

  /// Only the system settings can allow it.
  blocked,
}

/// The last known notification permission, read again when it matters.
@Riverpod(keepAlive: true)
class NotificationPermissionViewModel
    extends _$NotificationPermissionViewModel {
  bool _awaitingSettings = false;

  @override
  NotificationPermissionStatus build() =>
      NotificationPermissionStatus.notApplicable;

  /// Reads the permission again; the last known one stays when that fails.
  Future<NotificationPermissionStatus> refresh() async {
    try {
      state = await ref.read(notificationPermissionServiceProvider).check();
    } on Object catch (error, stackTrace) {
      ref
          .read(errorReporterProvider)
          .report(error, stackTrace, context: 'Reading the permission');
    }
    return state;
  }

  /// Makes sure reminders can be delivered and turns them on. [explain] says
  /// why before the system prompts, and returns whether to go ahead.
  Future<NotificationSetup> ensureNotifications({
    required Future<bool> Function() explain,
  }) async {
    var status = await refresh();
    if (status == NotificationPermissionStatus.denied) {
      if (!await explain()) return NotificationSetup.declined;
      status = state = await ref
          .read(notificationPermissionServiceProvider)
          .request();
    }
    return switch (status) {
      NotificationPermissionStatus.granted ||
      NotificationPermissionStatus.notApplicable => _turnOn(),
      NotificationPermissionStatus.denied => NotificationSetup.denied,
      NotificationPermissionStatus.permanentlyDenied =>
        NotificationSetup.blocked,
    };
  }

  /// Sends the user to the system settings, to be checked on [resume].
  Future<void> openSystemSettings() async {
    _awaitingSettings = true;
    await ref.read(notificationPermissionServiceProvider).openSystemSettings();
  }

  /// Reads the permission as the app comes back. After a trip to the system
  /// settings it gives how that ended; otherwise null.
  Future<NotificationSetup?> resume() async {
    final status = await refresh();
    if (!_awaitingSettings) return null;
    _awaitingSettings = false;
    return status.allowed ? _turnOn() : NotificationSetup.blocked;
  }

  NotificationSetup _turnOn() {
    if (ref.read(settingsViewModelProvider).notifications) {
      return NotificationSetup.alreadyOn;
    }
    ref.read(settingsViewModelProvider.notifier).setNotifications(value: true);
    return NotificationSetup.turnedOn;
  }
}
