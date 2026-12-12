import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _blue = Color(0xFF0B57D0);

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

ShapeButton _button(WidgetTester tester) =>
    tester.widget<ShapeButton>(find.byType(ShapeButton));

void main() {
  testWidgets('a selected color is a cookie with a check', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        SwatchButton(
          color: _blue,
          onColor: Colors.white,
          selected: true,
          onTap: () => taps++,
          label: 'Blue color',
        ),
      ),
    );

    expect(_button(tester).shape, MShape.cookie9);
    expect(_button(tester).rotation, SwatchButton.selectedRotation);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(tester.getSize(find.byType(SwatchButton)), const Size.square(48));
    expect(
      tester.getSemantics(find.byType(SwatchButton)),
      matchesSemantics(
        label: 'Blue color',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
      ),
    );

    await tester.tap(find.byType(SwatchButton));
    expect(taps, 1);
  });

  testWidgets('an unselected color is a circle', (tester) async {
    await tester.pumpWidget(
      _app(
        SwatchButton(
          color: _blue,
          onColor: Colors.white,
          selected: false,
          onTap: () {},
          label: 'Blue color',
        ),
      ),
    );

    expect(_button(tester).shape, MShape.circle);
    expect(_button(tester).rotation, 0);
    expect(
      tester
          .widget<AnimatedScale>(
            find
                .ancestor(
                  of: find.byIcon(Icons.check_rounded),
                  matching: find.byType(AnimatedScale),
                )
                .first,
          )
          .scale,
      0,
    );
  });

  testWidgets('a shape swatch keeps its shape and has no check', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        SwatchButton(
          color: _blue,
          onColor: Colors.white,
          selected: true,
          onTap: () {},
          label: 'Flower',
          shape: MShape.flower,
        ),
      ),
    );

    expect(_button(tester).shape, MShape.flower);
    expect(find.byIcon(Icons.check_rounded), findsNothing);
  });

  testWidgets('the caption is tappable too', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        SwatchButton(
          color: _blue,
          onColor: Colors.white,
          selected: false,
          onTap: () => taps++,
          label: 'Blue color',
          caption: 'Blue',
        ),
      ),
    );

    await tester.tap(find.text('Blue'));

    expect(taps, 1);
    expect(tester.getSize(find.byType(SwatchButton)).width, 48 + AppSpacing.sm);
  });
}
