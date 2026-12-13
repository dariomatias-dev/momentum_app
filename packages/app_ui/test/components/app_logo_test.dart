import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _label = 'Momentum';

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

final Finder _paint = find.descendant(
  of: find.byType(AppLogo),
  matching: find.byType(CustomPaint),
);

void main() {
  testWidgets('is an image with a name, at the given size', (tester) async {
    await tester.pumpWidget(
      _app(const AppLogo(semanticsLabel: _label, size: 96)),
    );

    expect(tester.getSize(find.byType(AppLogo)), const Size.square(96));
    expect(
      tester.getSemantics(find.byType(AppLogo)),
      matchesSemantics(label: _label, isImage: true),
    );
  });

  testWidgets('draws the check over the shape', (tester) async {
    await tester.pumpWidget(_app(const AppLogo(semanticsLabel: _label)));

    expect(
      tester.getSize(find.byType(AppLogo)),
      const Size.square(AppLogo.defaultSize),
    );
    expect(_paint, paints..path(style: PaintingStyle.stroke));
  });

  testWidgets('has no check before it starts', (tester) async {
    await tester.pumpWidget(
      _app(const AppLogo(semanticsLabel: _label, progress: 0)),
    );

    expect(_paint, paintsNothing);
  });

  testWidgets('repaints only when the check changes', (tester) async {
    CustomPainter painter() => tester.widget<CustomPaint>(_paint).painter!;

    await tester.pumpWidget(
      _app(const AppLogo(semanticsLabel: _label, progress: 0.5)),
    );
    final half = painter();
    await tester.pumpWidget(_app(const AppLogo(semanticsLabel: _label)));

    expect(painter().shouldRepaint(half), isTrue);
    expect(painter().shouldRepaint(painter()), isFalse);
  });
}
