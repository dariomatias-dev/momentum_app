import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/errors/app_failure_screen.dart';
import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/features/reminders/presentation/view_models/reminder_sync.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

/// Prepares what the app needs before its first frame.
///
/// The settings and the system accent are waited for, so the first frame
/// already has the colors of the user. Tasks and habits are only started:
/// [appDataProvider] says when they are ready.
Future<ProviderContainer> bootstrap({
  List<Override> overrides = const [],
}) async {
  final container = ProviderContainer(overrides: overrides);
  await Future.wait([
    container.read(settingsViewModelProvider.notifier).load(),
    container.read(systemAccentProvider.notifier).load(),
  ]);
  // Listening starts the load and keeps a failure in the provider.
  container
    ..listen(appDataProvider, (_, _) {})
    // Schedules the reminders once that is in, and after every change.
    ..listen(reminderSyncProvider, (_, _) {});
  return container;
}

/// Starts the app, or shows why it could not and offers to try again.
Future<void> launch({
  required ErrorReporter reporter,
  Future<ProviderContainer> Function() prepare = bootstrap,
  void Function(Widget app) run = runApp,
}) async {
  try {
    final container = await prepare();
    run(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
  } on Object catch (error, stackTrace) {
    reporter.report(error, stackTrace, context: 'Starting the app');
    run(
      AppFailureScreen(
        onRetry: () =>
            unawaited(launch(reporter: reporter, prepare: prepare, run: run)),
      ),
    );
  }
}
