import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Captures the [BuildContext] under the given app and system settings.
Future<BuildContext> _context(
  WidgetTester tester, {
  bool? app,
  bool system = false,
}) async {
  late BuildContext captured;
  Widget child = Builder(
    builder: (context) {
      captured = context;
      return const SizedBox();
    },
  );
  if (app != null) child = MotionScope(reduceMotion: app, child: child);
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: system),
      child: child,
    ),
  );
  return captured;
}

void main() {
  testWidgets('motion is full without any reduction', (tester) async {
    final context = await _context(tester);

    expect(Motion.reduced(context), isFalse);
    expect(
      Motion.spatial(context).duration,
      MotionTokens.spatialDefault.duration,
    );
  });

  testWidgets('the app setting reduces motion', (tester) async {
    final context = await _context(tester, app: true);

    expect(Motion.reduced(context), isTrue);
  });

  testWidgets('the system setting reduces motion', (tester) async {
    final context = await _context(tester, app: false, system: true);

    expect(Motion.reduced(context), isTrue);
  });

  testWidgets('every spring collapses to instant when reduced', (tester) async {
    final context = await _context(tester, app: true);

    for (final spec in [
      Motion.spatialFast(context),
      Motion.spatial(context),
      Motion.spatialSlow(context),
      Motion.effectsFast(context),
      Motion.effects(context),
      Motion.effectsSlow(context),
    ]) {
      expect(spec, same(SpringSpec.instant));
    }
  });

  testWidgets('every spring keeps its own duration otherwise', (tester) async {
    final context = await _context(tester, app: false);

    expect(Motion.spatialFast(context).curve, MotionTokens.spatialFast);
    expect(Motion.spatialSlow(context).curve, MotionTokens.spatialSlow);
    expect(Motion.effectsFast(context).curve, MotionTokens.effectsFast);
    expect(Motion.effects(context).curve, MotionTokens.effectsDefault);
    expect(Motion.effectsSlow(context).curve, MotionTokens.effectsSlow);
  });

  test('notifies dependents only when the setting changes', () {
    const on = MotionScope(reduceMotion: true, child: SizedBox());
    const alsoOn = MotionScope(reduceMotion: true, child: SizedBox());
    const off = MotionScope(reduceMotion: false, child: SizedBox());

    expect(on.updateShouldNotify(alsoOn), isFalse);
    expect(on.updateShouldNotify(off), isTrue);
  });
}
