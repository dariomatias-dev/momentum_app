import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _orange = Color(0xFFB3541E);

class _Harness extends StatefulWidget {
  const new({required this.reduce});

  final bool reduce;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: MotionScope(
      reduceMotion: widget.reduce,
      child: Scaffold(
        body: Center(
          child: ShapeCheck(
            checked: _checked,
            shape: MShape.triangle,
            color: _orange,
            semanticLabel: 'Buy milk',
            onChanged: (value) => setState(() => _checked = value),
          ),
        ),
      ),
    ),
  );
}

PolarShapeBorder _border(WidgetTester tester) {
  final box = tester.widget<AnimatedContainer>(
    find.descendant(
      of: find.byType(ShapeCheck),
      matching: find.byType(AnimatedContainer),
    ),
  );
  return (box.decoration! as ShapeDecoration).shape as PolarShapeBorder;
}

PolarShapeBorder _painted(WidgetTester tester) {
  final box = tester.widget<DecoratedBox>(
    find
        .descendant(
          of: find.byType(ShapeCheck),
          matching: find.byType(DecoratedBox),
        )
        .first,
  );
  return (box.decoration as ShapeDecoration).shape as PolarShapeBorder;
}

double _checkScale(WidgetTester tester) => tester
    .widget<AnimatedScale>(
      find
          .ancestor(
            of: find.byIcon(Icons.check_rounded),
            matching: find.byType(AnimatedScale),
          )
          .first,
    )
    .scale;

void main() {
  testWidgets('unchecked shows the priority outline without a check', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness(reduce: false));

    final border = _border(tester);
    expect(border.radii, same(MShape.triangle.radii));
    expect(border.side.width, ShapeCheck.outlineWidth);
    expect(_checkScale(tester), 0);
    expect(
      tester.getSemantics(find.byType(ShapeCheck)),
      matchesSemantics(
        label: 'Buy milk',
        isButton: true,
        hasCheckedState: true,
        hasTapAction: true,
      ),
    );
  });

  testWidgets('checking morphs into the filled cookie', (tester) async {
    await tester.pumpWidget(const _Harness(reduce: false));

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    expect(MShape.isCanonical(_painted(tester).radii), isFalse);

    await tester.pumpAndSettle();
    final border = _painted(tester);
    expect(border.radii, same(ShapeCheck.checkedShape.radii));
    expect(border.side, BorderSide.none);
    expect(_checkScale(tester), 1);

    await tester.tap(find.byType(ShapeCheck));
    await tester.pumpAndSettle();
    expect(_painted(tester).radii, same(MShape.triangle.radii));
  });

  // Reduced motion swaps at once, with no frame in between.
  testWidgets('reduced motion swaps without intermediate frames', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness(reduce: true));

    await tester.tap(find.byType(ShapeCheck));
    await tester.pump();
    await tester.pump();

    expect(_painted(tester).radii, same(ShapeCheck.checkedShape.radii));
    expect(tester.hasRunningAnimations, isFalse);
  });
}
