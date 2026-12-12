import 'package:app_ui/app_ui.dart';
import 'package:app_ui/src/shapes/polar_path_cache.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(debugClearPolarPathCache);

  test('fills the rect it is drawn in', () {
    const rect = Rect.fromLTWH(10, 20, 100, 60);
    final bounds = polarPath(rect, MShape.square.radii).getBounds();

    expect(bounds.left, closeTo(rect.left, 0.5));
    expect(bounds.top, closeTo(rect.top, 0.5));
    expect(bounds.right, closeTo(rect.right, 0.5));
    expect(bounds.bottom, closeTo(rect.bottom, 0.5));
  });

  test('rotation turns the shape around its center', () {
    const rect = Rect.fromLTWH(0, 0, 100, 100);
    final upright = polarPath(rect, MShape.triangle.radii).getBounds();
    final turned = polarPath(
      rect,
      MShape.triangle.radii,
      rotation: 3.14159,
    ).getBounds();

    expect(turned.center.dy, isNot(closeTo(upright.center.dy, 1)));
  });

  test('reuses the path of a canonical shape', () {
    const rect = Rect.fromLTWH(0, 0, 40, 40);
    final first = polarPath(rect, MShape.flower.radii);

    expect(identical(polarPath(rect, MShape.flower.radii), first), isTrue);
    expect(debugPolarPathCacheLength, 1);
  });

  test('never caches a morph in progress', () {
    const rect = Rect.fromLTWH(0, 0, 40, 40);
    final morph = lerpRadii(MShape.circle.radii, MShape.gem.radii, 0.3);

    polarPath(rect, morph);

    expect(debugPolarPathCacheLength, 0);
  });

  test('the ${kPolarPathCacheSize + 1}th path evicts the first', () {
    final radii = MShape.cookie9.radii;
    Rect rect(int i) => Rect.fromLTWH(0, 0, 10.0 + i, 10);

    for (var i = 0; i < kPolarPathCacheSize; i++) {
      polarPath(rect(i), radii);
    }
    expect(debugPolarPathCacheLength, kPolarPathCacheSize);
    expect(debugPolarPathCached(rect(0), radii), isTrue);

    polarPath(rect(kPolarPathCacheSize), radii);

    expect(debugPolarPathCacheLength, kPolarPathCacheSize);
    expect(debugPolarPathCached(rect(0), radii), isFalse);
    expect(debugPolarPathCached(rect(1), radii), isTrue);
  });

  test('a recently used path survives eviction', () {
    final radii = MShape.cookie9.radii;
    Rect rect(int i) => Rect.fromLTWH(0, 0, 10.0 + i, 10);

    for (var i = 0; i < kPolarPathCacheSize; i++) {
      polarPath(rect(i), radii);
    }
    polarPath(rect(0), radii);
    polarPath(rect(kPolarPathCacheSize), radii);

    expect(debugPolarPathCached(rect(0), radii), isTrue);
    expect(debugPolarPathCached(rect(1), radii), isFalse);
  });
}
