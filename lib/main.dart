import 'package:flutter/widgets.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/errors/error_handlers.dart';
import 'package:momentum/src/core/errors/log_error_reporter.dart';

void main() {
  const reporter = LogErrorReporter();
  runGuarded(reporter, () async {
    WidgetsFlutterBinding.ensureInitialized();
    await launch(reporter: reporter);
  });
}
