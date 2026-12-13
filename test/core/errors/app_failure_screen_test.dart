import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/errors/app_failure_screen.dart';

import '../../helpers/fake_error_reporter.dart';

void main() {
  testWidgets('a failed start is reported, shown and can be retried', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final reporter = FakeErrorReporter();
    final shown = <Widget>[];
    var attempts = 0;

    await launch(
      reporter: reporter,
      prepare: () async {
        if (attempts++ == 0) throw StateError('no disk');
        final container = ProviderContainer();
        addTearDown(container.dispose);
        return container;
      },
      run: shown.add,
    );
    await tester.pumpWidget(shown.last);
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(AppFailureScreen), findsOneWidget);
    expect(find.text('Algo deu errado'), findsOneWidget);
    expect(reporter.reports.single.context, 'Starting the app');

    await tester.tap(find.text('Tentar de novo'));
    await tester.pumpWidget(shown.last);

    expect(find.byType(MomentumApp), findsOneWidget);
  });
}
