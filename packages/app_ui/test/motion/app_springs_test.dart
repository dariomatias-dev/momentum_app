import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SpringCurve', () {
    test('starts at 0 and settles at 1', () {
      final curve = MotionTokens.spatialDefault;

      expect(curve.transform(0), 0);
      expect(curve.transform(1), 1);
      expect(curve.transformInternal(1), closeTo(1, 0.01));
    });

    test('spatial springs overshoot, effects springs do not', () {
      double peak(SpringCurve curve) {
        var max = 0.0;
        for (var i = 1; i < 100; i++) {
          final value = curve.transform(i / 100);
          if (value > max) max = value;
        }
        return max;
      }

      expect(peak(MotionTokens.spatialFast), greaterThan(1));
      expect(peak(MotionTokens.effectsDefault), lessThanOrEqualTo(1));
    });

    test('settle time is clamped between 120 ms and 1 s', () {
      final stiff = SpringCurve(stiffness: 100000, dampingRatio: 1);
      final loose = SpringCurve(stiffness: 1, dampingRatio: 0.1);

      expect(stiff.settleSeconds, 0.12);
      expect(loose.settleSeconds, 1);
      expect(loose.duration, const Duration(seconds: 1));
    });

    test('stiffer springs settle sooner', () {
      expect(
        MotionTokens.spatialFast.duration,
        lessThan(MotionTokens.spatialDefault.duration),
      );
      expect(
        MotionTokens.spatialDefault.duration,
        lessThan(MotionTokens.spatialSlow.duration),
      );
      expect(
        MotionTokens.effectsFast.duration,
        lessThan(MotionTokens.effectsSlow.duration),
      );
    });
  });

  test('SpringSpec.instant applies at once', () {
    expect(SpringSpec.instant.duration, Duration.zero);
    expect(SpringSpec.instant.curve, Curves.linear);
  });
}
