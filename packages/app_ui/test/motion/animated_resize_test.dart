import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    required double height,
    bool reduceMotion = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: MotionScope(
        reduceMotion: reduceMotion,
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [AnimatedResize(child: SizedBox(height: height))],
            ),
          ),
        ),
      ),
    ),
  );

  double heightOf(WidgetTester tester) =>
      tester.getSize(find.byType(AnimatedResize)).height;

  testWidgets('grows along the way to the new size', (tester) async {
    await pump(tester, height: 10);
    await pump(tester, height: 100);
    await tester.pump(const Duration(milliseconds: 50));

    expect(heightOf(tester), greaterThan(10));
    await tester.pumpAndSettle();
    expect(heightOf(tester), 100);
  });

  testWidgets('takes the new size at once with motion reduced', (tester) async {
    await pump(tester, height: 10, reduceMotion: true);
    await pump(tester, height: 100, reduceMotion: true);

    expect(tester.takeException(), isNull);
    expect(heightOf(tester), 100);
  });
}
