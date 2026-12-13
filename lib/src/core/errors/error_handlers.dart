import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/errors/error_reporter.dart';

/// Runs [body] with every failure that nothing else catches going to
/// [reporter]: of the framework, of the platform and of detached futures.
void runGuarded(ErrorReporter reporter, Future<void> Function() body) {
  // The zone owns what happens to the body; there is nothing to wait for.
  unawaited(
    runZonedGuarded(
      () async {
        FlutterError.onError = (details) {
          reporter.report(
            details.exception,
            details.stack ?? StackTrace.current,
            context: details.context?.toDescription(),
          );
          FlutterError.presentError(details);
        };
        // Reporting is handling: the app goes on.
        PlatformDispatcher.instance.onError = (error, stackTrace) {
          reporter.report(
            error,
            stackTrace,
            context: 'Uncaught platform error',
          );
          return true;
        };
        await body();
      },
      (error, stackTrace) =>
          reporter.report(error, stackTrace, context: 'Uncaught error'),
    ),
  );
}
