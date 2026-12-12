import 'dart:math' as math;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('radii', () {
    test('every shape has $kShapeSamples samples', () {
      for (final shape in MShape.values) {
        expect(shape.radii, hasLength(kShapeSamples), reason: shape.name);
      }
    });

    test('are computed once and shared', () {
      expect(identical(MShape.flower.radii, MShape.flower.radii), isTrue);
    });

    test('touch the bounding box', () {
      for (final shape in MShape.values) {
        var extent = 0.0;
        for (var i = 0; i < kShapeSamples; i++) {
          final theta = i / kShapeSamples * 2 * math.pi;
          final r = shape.radii[i];
          extent = math.max(
            extent,
            math.max((r * math.cos(theta)).abs(), (r * math.sin(theta)).abs()),
          );
        }
        expect(extent, closeTo(1, 1e-9), reason: shape.name);
      }
    });

    test('a circle has a constant radius', () {
      for (final r in MShape.circle.radii) {
        expect(r, closeTo(1, 1e-9));
      }
    });

    test('lobed shapes vary their radius', () {
      final radii = MShape.burst.radii;
      expect(radii.reduce(math.max) - radii.reduce(math.min), greaterThan(0.1));
    });
  });

  test('isCanonical recognizes shared tables by identity', () {
    final radii = MShape.gem.radii;

    expect(MShape.isCanonical(radii), isTrue);
    expect(MShape.isCanonical(List.of(radii)), isFalse);
  });

  test('byName finds a shape or falls back', () {
    expect(MShape.byName('sunny'), MShape.sunny);
    expect(MShape.byName('gone'), MShape.cookie9);
    expect(MShape.byName(null, fallback: MShape.circle), MShape.circle);
  });

  test('avatar and loading lists use distinct shapes', () {
    expect(MShape.avatarShapes.toSet(), hasLength(MShape.avatarShapes.length));
    expect(MShape.avatarShapes, hasLength(12));
    expect(MShape.loadingCycle, hasLength(7));
  });

  group('lerpRadii', () {
    final a = MShape.circle.radii;
    final b = MShape.square.radii;

    test('returns the canonical tables at the ends', () {
      expect(identical(lerpRadii(a, b, 0), a), isTrue);
      expect(identical(lerpRadii(a, b, 1), b), isTrue);
      expect(identical(lerpRadii(a, a, 0.5), a), isTrue);
    });

    test('interpolates each sample in between', () {
      final mid = lerpRadii(a, b, 0.5);

      expect(MShape.isCanonical(mid), isFalse);
      for (var i = 0; i < kShapeSamples; i++) {
        expect(mid[i], closeTo((a[i] + b[i]) / 2, 1e-12));
      }
    });
  });
}
