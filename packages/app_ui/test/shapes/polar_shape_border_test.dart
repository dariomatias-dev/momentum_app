import 'dart:ui' as ui;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 100, 100);

  test('uses the shared radii of its shape', () {
    expect(
      identical(PolarShapeBorder(MShape.gem).radii, MShape.gem.radii),
      isTrue,
    );
  });

  test('outer path fills the rect, inner path clears the stroke', () {
    final border = PolarShapeBorder(
      MShape.square,
      side: const BorderSide(width: 4),
    );

    expect(border.dimensions, const EdgeInsets.all(4));
    expect(border.getOuterPath(rect).getBounds().width, closeTo(100, 0.5));
    expect(border.getInnerPath(rect).getBounds().width, closeTo(92, 0.5));
  });

  test('paints a stroke only when the side is visible', () {
    void paint(PolarShapeBorder border) {
      final recorder = ui.PictureRecorder();
      border.paint(Canvas(recorder), rect);
      recorder.endRecording().dispose();
    }

    expect(() => paint(PolarShapeBorder(MShape.circle)), returnsNormally);
    expect(
      () => paint(
        PolarShapeBorder(MShape.circle, side: const BorderSide(width: 2)),
      ),
      returnsNormally,
    );
  });

  test('copyWith and scale keep the shape', () {
    final border = PolarShapeBorder(MShape.flower, rotation: 1);
    final copy = border.copyWith(side: const BorderSide(width: 3));
    final kept = border.copyWith();
    final scaled = PolarShapeBorder(
      MShape.flower,
      side: const BorderSide(width: 2),
    ).scale(2) as PolarShapeBorder;

    expect(copy, isA<PolarShapeBorder>());
    expect(identical((copy as PolarShapeBorder).radii, border.radii), isTrue);
    expect(copy.rotation, 1);
    expect(copy.side.width, 3);
    expect(kept, border);
    expect(scaled.side.width, 4);
  });

  group('lerp', () {
    final circle = PolarShapeBorder(MShape.circle);
    final square = PolarShapeBorder(MShape.square, rotation: 2);

    test('morphs between two shapes', () {
      final mid = square.lerpFrom(circle, 0.5)! as PolarShapeBorder;

      expect(MShape.isCanonical(mid.radii), isFalse);
      expect(mid.rotation, 1);
      expect(circle.lerpTo(square, 1), square);
    });

    test('morphs to and from a CircleBorder', () {
      final from =
          square.lerpFrom(const CircleBorder(), 0)! as PolarShapeBorder;
      final to = square.lerpTo(const CircleBorder(), 1)! as PolarShapeBorder;

      expect(identical(from.radii, MShape.circle.radii), isTrue);
      expect(identical(to.radii, MShape.circle.radii), isTrue);
    });

    test('leaves other borders to the default cross-fade', () {
      expect(square.lerpFrom(const StadiumBorder(), 0.5), isNull);
      expect(square.lerpTo(const StadiumBorder(), 0.5), isNull);
    });
  });

  test('equality compares radii by identity', () {
    final a = PolarShapeBorder(MShape.sunny);
    final b = PolarShapeBorder(MShape.sunny);
    final copied = PolarShapeBorder.raw(List.of(MShape.sunny.radii));

    expect(a, b);
    expect(a.hashCode, b.hashCode);
    expect(a, isNot(copied));
  });

  testWidgets('animates between shapes inside an AnimatedContainer', (
    tester,
  ) async {
    Widget box(MShape shape) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 80,
          height: 80,
          decoration: ShapeDecoration(
            color: const Color(0xFF0B57D0),
            shape: PolarShapeBorder(shape),
          ),
        ),
      ),
    );

    await tester.pumpWidget(box(MShape.circle));
    await tester.pumpWidget(box(MShape.burst));
    await tester.pump(const Duration(milliseconds: 100));

    final decoration =
        tester.widget<DecoratedBox>(find.byType(DecoratedBox)).decoration
            as ShapeDecoration;
    final midway = decoration.shape as PolarShapeBorder;
    expect(MShape.isCanonical(midway.radii), isFalse);

    await tester.pumpAndSettle();
    final settled =
        tester.widget<DecoratedBox>(find.byType(DecoratedBox)).decoration
            as ShapeDecoration;
    expect((settled.shape as PolarShapeBorder).radii, MShape.burst.radii);
  });
}
