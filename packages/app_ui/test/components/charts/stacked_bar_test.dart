import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(List<(double, Color)> parts) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(width: 203, child: StackedBar(parts: parts)),
    ),
  ),
);

void main() {
  testWidgets('sizes segments by value and skips zeros', (tester) async {
    await tester.pumpWidget(
      _app([(1, Colors.red), (0, Colors.green), (3, Colors.blue)]),
    );

    final segments = find.byType(AnimatedContainer);
    expect(segments, findsNWidgets(2));
    expect(tester.getSize(segments.first).width, 50);
    expect(tester.getSize(segments.last).width, 150);

    final first =
        tester.widget<AnimatedContainer>(segments.first).decoration!
            as BoxDecoration;
    final radius = first.borderRadius! as BorderRadius;
    expect(radius.topLeft.x, StackedBar.defaultHeight / 2);
    expect(radius.topRight.x, AppRadius.extraSmall);
  });

  testWidgets('shows an empty track without values', (tester) async {
    await tester.pumpWidget(_app([(0, Colors.red)]));

    expect(find.byType(AnimatedContainer), findsNothing);
    expect(
      tester.getSize(find.byType(StackedBar)),
      const Size(203, StackedBar.defaultHeight),
    );
  });
}
