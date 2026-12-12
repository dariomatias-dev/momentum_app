import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

Color? _valueColor(WidgetTester tester, String value) =>
    tester.widget<Text>(find.text(value)).style?.color;

void main() {
  testWidgets('a placeholder value with a chevron opens the picker', (
    tester,
  ) async {
    var opened = 0;
    await tester.pumpWidget(
      _app(
        PickerTile(
          icon: Icons.repeat,
          title: 'Repeat',
          value: 'Never',
          onTap: () => opened++,
        ),
      ),
    );

    final cs = Theme.of(tester.element(find.byType(PickerTile))).colorScheme;
    expect(_valueColor(tester, 'Never'), cs.onSurfaceVariant);
    expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);

    await tester.tap(find.text('Repeat'));
    expect(opened, 1);
  });

  testWidgets('a set value is highlighted and can be cleared', (tester) async {
    var cleared = 0;
    await tester.pumpWidget(
      _app(
        PickerTile(
          icon: Icons.event,
          title: 'Date',
          value: 'Tomorrow',
          isSet: true,
          onTap: () {},
          onClear: () => cleared++,
          clearTooltip: 'Remove',
        ),
      ),
    );

    final cs = Theme.of(tester.element(find.byType(PickerTile))).colorScheme;
    expect(_valueColor(tester, 'Tomorrow'), cs.primary);
    expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    expect(find.byTooltip('Remove'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    expect(cleared, 1);
  });

  testWidgets('a disabled row is dimmed, explains why and has no clear', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        PickerTile(
          icon: Icons.alarm,
          title: 'Reminder',
          value: '08:00',
          isSet: true,
          onTap: null,
          onClear: () {},
          clearTooltip: 'Remove',
          subtitle: 'Set a date first',
        ),
      ),
    );

    final cs = Theme.of(tester.element(find.byType(PickerTile))).colorScheme;
    final dimmed = cs.onSurface.withValues(alpha: PickerTile.disabledOpacity);
    expect(_valueColor(tester, '08:00'), dimmed);
    expect(find.text('Set a date first'), findsOneWidget);
    expect(find.byIcon(Icons.close_rounded), findsNothing);
    expect(
      tester.widget<Icon>(find.byIcon(Icons.chevron_right_rounded)).color,
      dimmed,
    );
  });

  test('a clear button without a tooltip is rejected', () {
    expect(
      () => PickerTile(
        icon: Icons.event,
        title: 'Date',
        value: 'Today',
        onTap: () {},
        onClear: () {},
      ),
      throwsAssertionError,
    );
  });
}
