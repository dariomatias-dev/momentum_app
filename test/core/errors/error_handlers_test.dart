import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/errors/error_handlers.dart';

import '../../helpers/fake_error_reporter.dart';

void main() {
  test('every uncaught failure reaches the reporter', () async {
    final reporter = FakeErrorReporter();
    final frameworkHandler = FlutterError.onError;
    final presenter = FlutterError.presentError;
    final platformHandler = PlatformDispatcher.instance.onError;
    final presented = <Object>[];
    FlutterError.presentError = (details) => presented.add(details.exception);
    addTearDown(() {
      FlutterError.onError = frameworkHandler;
      FlutterError.presentError = presenter;
      PlatformDispatcher.instance.onError = platformHandler;
    });

    runGuarded(reporter, () async {
      unawaited(Future<void>.error('detached'));
    });
    FlutterError.onError!(
      FlutterErrorDetails(
        exception: 'framework',
        context: ErrorDescription('building'),
      ),
    );
    final handled = PlatformDispatcher.instance.onError!(
      'platform',
      StackTrace.current,
    );
    await Future<void>.delayed(Duration.zero);

    expect(handled, isTrue);
    expect(presented, ['framework']);
    expect(reporter.reports, [
      (error: 'framework', context: 'building'),
      (error: 'platform', context: 'Uncaught platform error'),
      (error: 'detached', context: 'Uncaught error'),
    ]);
  });
}
