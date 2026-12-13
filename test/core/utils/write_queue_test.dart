import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/write_queue.dart';

import '../../helpers/fake_error_reporter.dart';

void main() {
  test('runs the writes in order and goes on after a failure', () async {
    final reporter = FakeErrorReporter();
    final slow = Completer<void>();
    final ran = <String>[];
    final queue = WriteQueue(reporter)
      ..add(() async {
        await slow.future;
        ran.add('first');
      }, context: 'first')
      ..add(() async => throw StateError('full'), context: 'second')
      ..add(() async => ran.add('third'), context: 'third');

    expect(ran, isEmpty);
    slow.complete();
    await queue.done;

    expect(ran, ['first', 'third']);
    expect(reporter.reports.single.context, 'second');
  });
}
