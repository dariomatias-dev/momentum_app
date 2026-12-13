import 'package:momentum/src/core/errors/error_reporter.dart';

/// Runs writes one at a time, in the order they were asked for, so a view
/// model can change its state at once and store it behind.
class WriteQueue {
  /// A queue reporting failed writes to [reporter].
  new(this.reporter);

  /// Where failures go.
  final ErrorReporter reporter;

  Future<void> _last = Future.value();

  /// Completes when everything added so far has run.
  Future<void> get done => _last;

  /// Runs [write] after the ones before it. A failure is reported, saying
  /// what [context] was, and doesn't stop the writes after it.
  void add(Future<void> Function() write, {required String context}) {
    _last = _last.then((_) async {
      try {
        await write();
      } on Object catch (error, stackTrace) {
        reporter.report(error, stackTrace, context: context);
      }
    });
  }
}
