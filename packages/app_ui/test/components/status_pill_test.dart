import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _green = Color(0xFF146C2E);

Widget _app(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('StatusPill', () {
    testWidgets('medium shows label and icon on a tint', (tester) async {
      await tester.pumpWidget(
        _app(
          const StatusPill(
            label: '7 days',
            icon: Icons.local_fire_department,
            foreground: _green,
          ),
        ),
      );

      expect(find.text('7 days'), findsOneWidget);
      expect(tester.widget<Icon>(find.byType(Icon)).size, AppSizes.iconMd);
      final box = tester.widget<Container>(find.byType(Container));
      expect(
        (box.decoration! as BoxDecoration).color,
        _green.withValues(alpha: StatusPill.tintOpacity),
      );
    });

    testWidgets('small is bold with a smaller icon', (tester) async {
      await tester.pumpWidget(
        _app(
          const StatusPill(
            label: 'High',
            icon: Icons.flag,
            foreground: _green,
            background: Colors.white,
            size: PillSize.small,
          ),
        ),
      );

      expect(tester.widget<Icon>(find.byType(Icon)).size, AppSizes.iconXxs);
      final style = DefaultTextStyle.of(tester.element(find.text('High')))
          .style;
      expect(style.fontWeight, FontWeight.w800);
    });

    testWidgets('a child replaces the label and semantics override it', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const StatusPill(
            foreground: _green,
            emphasized: true,
            semanticsLabel: 'Streak of 3 days',
            child: Text('3'),
          ),
        ),
      );

      expect(find.text('3'), findsOneWidget);
      expect(find.bySemanticsLabel('Streak of 3 days'), findsOneWidget);
    });
  });

  group('IconLabel', () {
    testWidgets('fills the width and uses the primary color', (tester) async {
      await tester.pumpWidget(
        _app(const IconLabel(icon: Icons.insights, text: 'Best on Mondays')),
      );

      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.size, AppSizes.iconLg);
      expect(
        icon.color,
        Theme.of(tester.element(find.byType(IconLabel))).colorScheme.primary,
      );
      expect(find.byType(Expanded), findsOneWidget);
    });

    testWidgets('dense takes the text color', (tester) async {
      await tester.pumpWidget(
        _app(
          const IconLabel(
            icon: Icons.schedule,
            text: '08:00',
            dense: true,
            style: TextStyle(color: _green),
          ),
        ),
      );

      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.size, AppSizes.iconXs);
      expect(icon.color, _green);
      expect(find.byType(Expanded), findsNothing);
    });
  });
}
