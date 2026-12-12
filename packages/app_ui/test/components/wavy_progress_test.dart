import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(body: Center(child: child)),
  ),
);

CustomPainter _painter(WidgetTester tester, Type type) => tester
    .widget<CustomPaint>(
      find.descendant(
        of: find.byType(type),
        matching: find.byType(CustomPaint),
      ),
    )
    .painter!;

void main() {
  final indicators = <Type, Widget Function(double)>{
    WavyCircularProgress: (value) =>
        WavyCircularProgress(value: value, semanticsLabel: 'Today'),
    WavyLinearProgress: (value) =>
        WavyLinearProgress(value: value, semanticsLabel: 'Today'),
  };

  testWidgets('the circular indicator shows its child', (tester) async {
    await tester.pumpWidget(
      _app(const WavyCircularProgress(value: 0, child: Text('center'))),
    );

    expect(find.text('center'), findsOneWidget);
  });

  for (final MapEntry(key: type, value: build) in indicators.entries) {
    group('$type', () {
      testWidgets('announces its percentage', (tester) async {
        await tester.pumpWidget(_app(build(0.5)));

        expect(
          tester.getSemantics(find.byType(type)),
          matchesSemantics(label: 'Today', value: '50%'),
        );
      });

      testWidgets('crawls only while partly done', (tester) async {
        await tester.pumpWidget(_app(build(0)));
        // Settles only if nothing keeps ticking.
        await tester.pumpAndSettle();

        await tester.pumpWidget(_app(build(0.5)));
        await tester.pump(const Duration(seconds: 2));
        expect(tester.binding.hasScheduledFrame, isTrue);

        await tester.pumpWidget(_app(build(1)));
        await tester.pumpAndSettle();
        expect(tester.binding.hasScheduledFrame, isFalse);
      });

      // A stable value under reduced motion schedules no frames.
      testWidgets('is still when motion is reduced', (tester) async {
        await tester.pumpWidget(_app(build(0.5), reduce: true));
        await tester.pump(const Duration(seconds: 1));

        expect(tester.binding.hasScheduledFrame, isFalse);
      });

      testWidgets('repaints only when what it draws changes', (tester) async {
        await tester.pumpWidget(_app(build(0.5), reduce: true));
        final before = _painter(tester, type);

        await tester.pumpWidget(_app(build(0.5), reduce: true));
        expect(_painter(tester, type).shouldRepaint(before), isFalse);

        await tester.pumpWidget(_app(build(0.8), reduce: true));
        await tester.pump();
        expect(_painter(tester, type).shouldRepaint(before), isTrue);
      });

      testWidgets('paints at both ends of the range', (tester) async {
        for (final value in [0.0, 0.02, 0.98, 1.0, 1.4]) {
          await tester.pumpWidget(_app(build(value), reduce: true));
          await tester.pump();
          expect(tester.takeException(), isNull);
        }
      });
    });
  }
}
