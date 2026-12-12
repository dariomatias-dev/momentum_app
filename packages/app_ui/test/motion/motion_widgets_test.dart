import 'package:app_ui/app_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(body: Center(child: child)),
  ),
);

double _opacity(WidgetTester tester) =>
    tester.widget<Opacity>(find.byType(Opacity)).opacity;

void main() {
  group('Entrance', () {
    testWidgets('fades in after its stagger delay', (tester) async {
      await tester.pumpWidget(
        _app(const Entrance(index: 2, child: Text('item'))),
      );

      expect(_opacity(tester), 0);
      await tester.pump(AppDurations.staggerStep * 2);
      await tester.pump(const Duration(milliseconds: 50));
      expect(_opacity(tester), greaterThan(0));

      await tester.pumpAndSettle();
      expect(_opacity(tester), 1);
    });

    testWidgets('appears at once when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(const Entrance(child: Text('item')), reduce: true),
      );

      expect(_opacity(tester), 1);
    });

    testWidgets('cancels a pending start when removed', (tester) async {
      await tester.pumpWidget(
        _app(const Entrance(index: 5, child: Text('item'))),
      );
      await tester.pumpWidget(_app(const SizedBox()));

      await tester.pump(const Duration(seconds: 1));
      expect(find.text('item'), findsNothing);
    });

    testWidgets('caps the stagger', (tester) async {
      await tester.pumpWidget(
        _app(const Entrance(index: 50, child: Text('item'))),
      );

      await tester.pump(AppDurations.staggerStep * Entrance.maxStagger);
      await tester.pump(const Duration(milliseconds: 50));
      expect(_opacity(tester), greaterThan(0));
    });
  });

  group('Pressable', () {
    double scale(WidgetTester tester) =>
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

    testWidgets('squishes while pressed and reports taps', (tester) async {
      var taps = 0;
      var longPresses = 0;
      await tester.pumpWidget(
        _app(
          Pressable(
            onTap: () => taps++,
            onLongPress: () => longPresses++,
            semanticLabel: 'press me',
            child: const SizedBox(width: 80, height: 80),
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(Pressable)),
      );
      // With a long-press handler, tap-down waits for the press timeout.
      await tester.pump(kPressTimeout);
      expect(scale(tester), Pressable.defaultPressedScale);

      await gesture.up();
      await tester.pump();
      expect(scale(tester), 1);
      expect(taps, 1);

      await tester.longPress(find.byType(Pressable));
      expect(longPresses, 1);
      expect(find.bySemanticsLabel('press me'), findsOneWidget);
    });

    testWidgets('recovers when the press is cancelled', (tester) async {
      await tester.pumpWidget(
        _app(const Pressable(child: SizedBox(width: 80, height: 80))),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(Pressable)),
      );
      await tester.pump();
      await gesture.moveBy(const Offset(0, 300));
      await gesture.cancel();
      await tester.pump();

      expect(scale(tester), 1);
    });
  });

  group('AnimatedNumber', () {
    testWidgets('counts to a new value and announces only the end', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const AnimatedNumber(value: 0, suffix: '%')),
      );
      await tester.pumpWidget(
        _app(const AnimatedNumber(value: 100, suffix: '%')),
      );
      await tester.pump(const Duration(milliseconds: 100));

      final midway = tester.widget<Text>(find.byType(Text));
      expect(midway.data, isNot('100%'));
      expect(midway.semanticsLabel, '100%');

      await tester.pumpAndSettle();
      expect(find.text('100%'), findsOneWidget);
    });

    testWidgets('jumps straight to the value when motion is reduced', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const AnimatedNumber(value: 0), reduce: true),
      );
      await tester.pumpWidget(
        _app(const AnimatedNumber(value: 42), reduce: true),
      );
      await tester.pump();

      expect(find.text('42'), findsOneWidget);
    });
  });

  group('FadeThroughSwitcher', () {
    Widget switcher(String text, {bool reduce = false}) => _app(
      FadeThroughSwitcher(child: Text(text, key: ValueKey(text))),
      reduce: reduce,
    );

    testWidgets('fades and scales the new content in', (tester) async {
      await tester.pumpWidget(switcher('a'));
      await tester.pumpWidget(switcher('b'));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('a'), findsOneWidget);
      expect(find.text('b'), findsOneWidget);
      expect(find.byType(ScaleTransition), findsWidgets);

      await tester.pump(AppDurations.standard);
      expect(find.text('a'), findsNothing);
    });

    testWidgets('only fades, faster, when motion is reduced', (tester) async {
      await tester.pumpWidget(switcher('a', reduce: true));
      await tester.pumpWidget(switcher('b', reduce: true));
      await tester.pump(const Duration(milliseconds: 60));

      expect(
        find.ancestor(
          of: find.text('b'),
          matching: find.byType(ScaleTransition),
        ),
        findsNothing,
      );

      await tester.pump(AppDurations.reduced);
      expect(find.text('a'), findsNothing);
    });
  });
}
