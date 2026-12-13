/// Records failures the app recovered from or couldn't handle.
abstract interface class ErrorReporter {
  /// Records [error] and its [stackTrace]; [context] says what the app was
  /// doing.
  void report(Object error, StackTrace stackTrace, {String? context});
}
