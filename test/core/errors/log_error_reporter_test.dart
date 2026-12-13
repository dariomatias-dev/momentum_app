import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/errors/log_error_reporter.dart';

import '../../helpers/fake_error_reporter.dart';

void main() {
  test('the app reports to the device log without failing', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final reporter = container.read(errorReporterProvider);

    expect(reporter, isA<LogErrorReporter>());
    reporter
      ..report('boom', StackTrace.current)
      ..report('boom', StackTrace.current, context: 'loading');
  });

  test('the fake keeps what was reported', () {
    final reporter = FakeErrorReporter()
      ..report('boom', StackTrace.current, context: 'loading');

    expect(reporter.reports, [(error: 'boom', context: 'loading')]);
  });
}
