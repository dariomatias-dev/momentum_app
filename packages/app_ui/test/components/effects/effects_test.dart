import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _red = Color(0xFFB3261E);
const _box = SizedBox.square(dimension: 80);

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(body: Center(child: child)),
  ),
);

CustomPainter? _foreground(WidgetTester tester, Type type) => tester
    .widget<CustomPaint>(
      find.descendant(
        of: find.byType(type),
        matching: find.byType(CustomPaint),
      ),
    )
    .foregroundPainter;

void main() {
  group('one-shot effects', () {
    final effects = <Type, Widget Function(bool)>{
      BurstOnActivate: (on) =>
          BurstOnActivate(active: on, color: _red, child: _box),
      ShapeConfetti: (on) =>
          ShapeConfetti(play: on, colors: const [_red], child: _box),
    };

    for (final MapEntry(key: type, value: build) in effects.entries) {
      testWidgets('$type plays once when turned on', (tester) async {
        await tester.pumpWidget(_app(build(false)));
        expect(_foreground(tester, type), isNull);

        await tester.pumpWidget(_app(build(true)));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));
        final early = _foreground(tester, type)!;
        await tester.pump(const Duration(milliseconds: 200));
        expect(_foreground(tester, type)!.shouldRepaint(early), isTrue);

        await tester.pumpAndSettle();
        expect(_foreground(tester, type), isNull);
      });

      testWidgets('$type stays quiet on first build', (tester) async {
        await tester.pumpWidget(_app(build(true)));

        await tester.pump(const Duration(milliseconds: 200));
        expect(_foreground(tester, type), isNull);
      });

      testWidgets('$type does nothing when motion is reduced', (tester) async {
        await tester.pumpWidget(_app(build(false), reduce: true));
        await tester.pumpWidget(_app(build(true), reduce: true));
        await tester.pump(const Duration(milliseconds: 100));

        expect(_foreground(tester, type), isNull);
      });
    }

    test('confetti needs a color', () {
      expect(
        () => ShapeConfetti(play: false, colors: const [], child: _box),
        throwsAssertionError,
      );
    });
  });

  group('StrikeText', () {
    Widget text({required bool struck, bool rtl = false}) => _app(
      Directionality(
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
        child: SizedBox(
          width: 120,
          child: StrikeText(
            'Water the plants on the balcony',
            style: const TextStyle(fontSize: 16),
            struck: struck,
            lineColor: _red,
          ),
        ),
      ),
    );

    testWidgets('draws the line when struck and erases it', (tester) async {
      await tester.pumpWidget(text(struck: false));
      expect(_foreground(tester, StrikeText), isNull);

      await tester.pumpWidget(text(struck: true));
      await tester.pump(const Duration(milliseconds: 100));
      final drawing = _foreground(tester, StrikeText)!;
      await tester.pumpAndSettle();
      expect(_foreground(tester, StrikeText)!.shouldRepaint(drawing), isTrue);

      await tester.pumpWidget(text(struck: false));
      await tester.pumpAndSettle();
      expect(_foreground(tester, StrikeText), isNull);
    });

    testWidgets('draws right to left', (tester) async {
      await tester.pumpWidget(text(struck: true, rtl: true));
      await tester.pumpAndSettle();

      expect(_foreground(tester, StrikeText), isNotNull);
      expect(tester.takeException(), isNull);
    });
  });

  group('PopIn', () {
    double scale(WidgetTester tester) => tester
        .widget<Transform>(
          find.descendant(
            of: find.byType(PopIn),
            matching: find.byType(Transform),
          ),
        )
        .transform
        .storage[0];

    testWidgets('grows to full size on first build', (tester) async {
      await tester.pumpWidget(_app(const PopIn(child: _box)));
      expect(scale(tester), closeTo(PopIn.defaultFrom, 1e-9));

      await tester.pumpAndSettle();
      expect(scale(tester), closeTo(1, 1e-9));
    });

    testWidgets('is full size at once when motion is reduced', (tester) async {
      await tester.pumpWidget(_app(const PopIn(child: _box), reduce: true));

      expect(scale(tester), closeTo(1, 1e-9));
    });
  });

  group('RollingText', () {
    testWidgets('slides the new text in as the old one leaves', (tester) async {
      await tester.pumpWidget(_app(const RollingText('1')));
      await tester.pumpWidget(_app(const RollingText('2')));
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.text('1'), findsNothing);
    });

    testWidgets('swaps at once when motion is reduced', (tester) async {
      await tester.pumpWidget(_app(const RollingText('1'), reduce: true));
      await tester.pumpWidget(_app(const RollingText('2'), reduce: true));
      await tester.pump();
      await tester.pump();

      expect(find.text('1'), findsNothing);
      expect(find.text('2'), findsOneWidget);
    });
  });
}
