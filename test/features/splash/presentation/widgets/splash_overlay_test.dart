import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/features/splash/presentation/widgets/splash_overlay.dart';
import 'package:momentum/src/features/splash/presentation/widgets/splash_screen.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  const app = Text('app');

  Future<void> pump(
    WidgetTester tester,
    Future<void> data, {
    bool reduceMotion = false,
  }) => pumpApp(
    tester,
    MotionScope(
      reduceMotion: reduceMotion,
      child: const SplashOverlay(child: app),
    ),
    overrides: [appDataProvider.overrideWith((ref) => data)],
  );

  // Past the reveal and the fade out.
  Future<void> wait(WidgetTester tester) async {
    for (var frame = 0; frame < 4; frame++) {
      await tester.pump(const Duration(seconds: 1));
    }
  }

  testWidgets('leaves once the data is read and the reveal is over', (
    tester,
  ) async {
    await pump(tester, Future.value());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Tasks, habits and rhythm'), findsOneWidget);

    await wait(tester);

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('stays while the data is being read', (tester) async {
    final data = Completer<void>();
    await pump(tester, data.future);
    await wait(tester);
    expect(find.byType(SplashScreen), findsOneWidget);

    data.complete();
    await wait(tester);

    expect(find.byType(SplashScreen), findsNothing);
  });

  testWidgets('does not show with reduced motion', (tester) async {
    await pump(tester, Completer<void>().future, reduceMotion: true);

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('app'), findsOneWidget);
  });
}
