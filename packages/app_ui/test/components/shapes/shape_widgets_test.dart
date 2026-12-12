import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(body: Center(child: child)),
  ),
);

PolarShapeBorder _border(WidgetTester tester, Finder container) {
  final box = tester.widget<DecoratedBox>(
    find.descendant(of: container, matching: find.byType(DecoratedBox)).first,
  );
  return (box.decoration as ShapeDecoration).shape as PolarShapeBorder;
}

const _red = Color(0xFFB3261E);

void main() {
  group('AnimatedShape', () {
    testWidgets('morphs to a new shape', (tester) async {
      await tester.pumpWidget(
        _app(const AnimatedShape(shape: MShape.circle, color: _red, size: 80)),
      );
      await tester.pumpWidget(
        _app(
          const AnimatedShape(
            shape: MShape.burst,
            color: _red,
            size: 80,
            rotation: 0.25,
            spatial: false,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 40));

      final finder = find.byType(AnimatedShape);
      expect(MShape.isCanonical(_border(tester, finder).radii), isFalse);

      await tester.pumpAndSettle();
      final settled = _border(tester, finder);
      expect(settled.radii, same(MShape.burst.radii));
      expect(settled.rotation, closeTo(0.5 * 3.14159265, 1e-6));
    });

    testWidgets('changes at once when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(
          const AnimatedShape(shape: MShape.circle, color: _red, size: 80),
          reduce: true,
        ),
      );
      await tester.pumpWidget(
        _app(
          const AnimatedShape(shape: MShape.gem, color: _red, size: 80),
          reduce: true,
        ),
      );
      await tester.pump();

      expect(
        _border(tester, find.byType(AnimatedShape)).radii,
        same(MShape.gem.radii),
      );
    });
  });

  group('ShapeButton', () {
    testWidgets('taps, squishes and shows a state layer', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          ShapeButton(
            shape: MShape.cookie9,
            color: _red,
            size: 32,
            onTap: () => taps++,
            semanticLabel: 'Done',
            checked: false,
            child: const Icon(Icons.check),
          ),
        ),
      );

      expect(tester.getSize(find.byType(ShapeButton)), const Size(48, 48));

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(ShapeButton)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
        ShapeButton.defaultPressedScale,
      );
      expect(
        tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity,
        ShapeButton.stateLayerOpacity,
      );

      await gesture.up();
      await tester.pumpAndSettle();
      expect(taps, 1);
      expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
      expect(find.bySemanticsLabel('Done'), findsOneWidget);
    });

    testWidgets('recovers when the press is cancelled', (tester) async {
      await tester.pumpWidget(
        _app(
          ShapeButton(
            shape: MShape.circle,
            color: _red,
            size: 64,
            onTap: () {},
            stateLayerColor: _red,
          ),
        ),
      );

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(ShapeButton)),
      );
      await tester.pump();
      await gesture.moveBy(const Offset(0, 300));
      await gesture.cancel();
      await tester.pumpAndSettle();

      expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
      expect(tester.getSize(find.byType(ShapeButton)), const Size(64, 64));
    });
  });

  testWidgets('ShapeBlob fills its size with the shape', (tester) async {
    await tester.pumpWidget(
      _app(const ShapeBlob(shape: MShape.sunny, color: _red, size: 24)),
    );

    expect(tester.getSize(find.byType(ShapeBlob)), const Size(24, 24));
    expect(
      _border(tester, find.byType(ShapeBlob)).radii,
      same(MShape.sunny.radii),
    );
  });

  group('ShapeIcon', () {
    testWidgets('sizes the icon from the shape by default', (tester) async {
      await tester.pumpWidget(
        _app(
          const ShapeIcon(
            shape: MShape.flower,
            color: _red,
            icon: Icons.star,
            iconColor: Colors.white,
          ),
        ),
      );

      expect(tester.getSize(find.byType(ShapeIcon)), const Size.square(48));
      expect(
        tester.widget<Icon>(find.byType(Icon)).size,
        AppSizes.avatar * ShapeIcon.iconRatio,
      );
    });

    testWidgets('accepts an explicit icon size', (tester) async {
      await tester.pumpWidget(
        _app(
          const ShapeIcon(
            shape: MShape.flower,
            color: _red,
            icon: Icons.star,
            iconColor: Colors.white,
            iconSize: 12,
          ),
        ),
      );

      expect(tester.widget<Icon>(find.byType(Icon)).size, 12);
    });
  });

  group('SpinningShape', () {
    double turns(WidgetTester tester) => tester
        .widget<RotationTransition>(
          find.descendant(
            of: find.byType(SpinningShape),
            matching: find.byType(RotationTransition),
          ),
        )
        .turns
        .value;

    testWidgets('rotates over its period', (tester) async {
      await tester.pumpWidget(
        _app(
          const SpinningShape(
            shape: MShape.cookie12,
            color: _red,
            size: 100,
            child: Text('on top'),
          ),
        ),
      );
      await tester.pump(AppDurations.shapeRotation ~/ 4);

      expect(turns(tester), closeTo(0.25, 0.01));
      expect(find.text('on top'), findsOneWidget);
    });

    testWidgets('stands still when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(
          const SpinningShape(shape: MShape.cookie12, color: _red),
          reduce: true,
        ),
      );
      await tester.pump(const Duration(seconds: 3));

      expect(turns(tester), 0);
      expect(tester.hasRunningAnimations, isFalse);
    });
  });

  group('MorphingLoadingIndicator', () {
    testWidgets('loops through the shapes and is announced', (tester) async {
      await tester.pumpWidget(
        _app(const MorphingLoadingIndicator(semanticLabel: 'Loading')),
      );
      await tester.pump(AppDurations.morphStep * 1.5);
      await tester.pump(AppDurations.morphStep);

      expect(tester.hasRunningAnimations, isTrue);
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(
        tester.getSize(find.byType(MorphingLoadingIndicator)),
        const Size.square(48),
      );
    });

    testWidgets('repaints a still indicator when its color changes', (
      tester,
    ) async {
      Widget indicator(Color color) =>
          _app(MorphingLoadingIndicator(color: color), reduce: true);
      CustomPaint paint() => tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(MorphingLoadingIndicator),
          matching: find.byType(CustomPaint),
        ),
      );

      await tester.pumpWidget(indicator(_red));
      final before = paint().painter!;
      await tester.pumpWidget(indicator(_red));
      expect(paint().painter!.shouldRepaint(before), isFalse);

      await tester.pumpWidget(indicator(Colors.blue));
      expect(paint().painter!.shouldRepaint(before), isTrue);
    });

    testWidgets('holds still when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(
          const MorphingLoadingIndicator(size: 24, color: _red),
          reduce: true,
        ),
      );
      await tester.pump();

      expect(tester.hasRunningAnimations, isFalse);
    });
  });
}
