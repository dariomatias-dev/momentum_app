import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/errors/app_failure_screen.dart';
import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bootstrap.g.dart';

/// Completes when the tasks and habits have been read.
@Riverpod(keepAlive: true)
Future<void> appData(Ref ref) => Future.wait([
  ref.read(tasksViewModelProvider.notifier).load(),
  ref.read(habitsViewModelProvider.notifier).load(),
]);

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
  container.listen(appDataProvider, (_, _) {});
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
