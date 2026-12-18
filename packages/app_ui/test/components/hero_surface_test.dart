import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _seed = Color(0xFF6750A4);

Widget _app(Widget child, {Brightness brightness = Brightness.light}) =>
    MaterialApp(
      theme: AppTheme.build(AppTheme.scheme(_seed, brightness)),
      home: Scaffold(body: Center(child: child)),
    );

ColorScheme _scheme(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(HeroSurface))).colorScheme;

BoxDecoration _outer(WidgetTester tester) =>
    tester
            .widget<DecoratedBox>(
              find
                  .descendant(
                    of: find.byType(HeroSurface),
                    matching: find.byType(DecoratedBox),
                  )
                  .first,
            )
            .decoration
        as BoxDecoration;

void main() {
  testWidgets('brand lifts off a light canvas with a shadow', (tester) async {
    await tester.pumpWidget(_app(const HeroSurface(child: Text('Today'))));

    expect(find.text('Today'), findsOneWidget);
    expect(_outer(tester).boxShadow, hasLength(1));
    expect(find.byType(InkWell), findsNothing);
  });

  testWidgets('dark and soft heroes cast no shadow', (tester) async {
    await tester.pumpWidget(
      _app(
        const HeroSurface(child: Text('Today')),
        brightness: Brightness.dark,
      ),
    );
    await tester.pumpAndSettle();
    expect(_outer(tester).boxShadow, isNull);

    await tester.pumpWidget(
      _app(const HeroSurface(tone: HeroTone.soft, child: Text('Today'))),
    );
    await tester.pumpAndSettle();
    expect(_outer(tester).boxShadow, isNull);
  });

  testWidgets('foreground follows tone and brightness', (tester) async {
    await tester.pumpWidget(_app(const HeroSurface(child: Text('Today'))));
    final light = _scheme(tester);
    expect(HeroSurface.foreground(light), light.onPrimary);
    expect(
      HeroSurface.foreground(light, HeroTone.soft),
      light.onSecondaryContainer,
    );

    final dark = AppTheme.scheme(_seed, Brightness.dark);
    expect(HeroSurface.foreground(dark), dark.onPrimaryContainer);
  });

  testWidgets('a tappable hero is a button named after what it does', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        HeroSurface(
          onTap: () => taps++,
          tapHint: 'Show pending',
          child: const SizedBox(width: 200, height: 100),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.byType(InkWell)),
      matchesSemantics(
        isButton: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
        label: 'Show pending',
      ),
    );
  });
}
