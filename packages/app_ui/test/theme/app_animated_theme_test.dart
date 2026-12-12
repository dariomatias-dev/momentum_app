import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final light = AppTheme.build(
    AppTheme.scheme(const Color(0xFF0B57D0), Brightness.light),
  );
  final dark = AppTheme.build(
    AppTheme.scheme(const Color(0xFF0B57D0), Brightness.dark),
  );

  Future<void> pump(WidgetTester tester, ThemeData data) =>
      tester.pumpWidget(AppAnimatedTheme(data: data, child: const SizedBox()));

  ThemeData current(WidgetTester tester) =>
      Theme.of(tester.element(find.byType(SizedBox)));

  testWidgets('animates over 250 ms when the scheme changes', (tester) async {
    await pump(tester, light);
    expect(current(tester).colorScheme, light.colorScheme);

    await pump(tester, dark);
    await tester.pump(const Duration(milliseconds: 125));
    final midway = current(tester).colorScheme.surface;
    expect(midway, isNot(light.colorScheme.surface));
    expect(midway, isNot(dark.colorScheme.surface));

    await tester.pump(const Duration(milliseconds: 125));
    // Theme.of returns a localized copy, so compare what the tween produced.
    expect(current(tester).colorScheme, dark.colorScheme);
  });

  testWidgets('keeps the target chip and app bar themes midway', (
    tester,
  ) async {
    await pump(tester, light);
    await pump(tester, dark);
    await tester.pump(const Duration(milliseconds: 100));

    expect(current(tester).chipTheme, dark.chipTheme);
    expect(current(tester).appBarTheme, dark.appBarTheme);
  });

  test('a finished tween is exactly the target', () {
    final tween = StableThemeTween(begin: light, end: dark);

    expect(tween.lerp(1), dark);
    expect(tween.lerp(0.5).chipTheme, dark.chipTheme);
  });
}
