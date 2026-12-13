import 'package:momentum/src/core/errors/error_reporter.dart';

/// [ErrorReporter] that keeps what was reported.
class FakeErrorReporter implements ErrorReporter {
  /// Every report, oldest first.
  final reports = <({Object error, String? context})>[];

  @override
  void report(Object error, StackTrace stackTrace, {String? context}) =>
      reports.add((error: error, context: context));
}
