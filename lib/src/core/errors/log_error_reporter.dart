import 'dart:developer' as developer;

import 'package:momentum/src/core/errors/error_reporter.dart';

/// [ErrorReporter] that writes to the device log. Nothing leaves the device.
class LogErrorReporter implements ErrorReporter {
  /// A log reporter.
  const new();

  @override
  void report(Object error, StackTrace stackTrace, {String? context}) {
    developer.log(
      context ?? 'Unhandled error',
      name: 'momentum',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
