import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late List<String> picked;

  Widget app() => MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        actions: [
          OverflowMenuButton(
            tooltip: 'More options',
            items: [
              OverflowMenuItem(
                icon: Icons.archive,
                label: 'Archive',
                onPressed: () => picked.add('archive'),
              ),
              OverflowMenuItem(
                icon: Icons.delete,
                label: 'Delete',
                destructive: true,
                onPressed: () => picked.add('delete'),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  setUp(() => picked = []);

  testWidgets('opens its entries and runs the chosen one', (tester) async {
    await tester.pumpWidget(app());
    expect(find.text('Archive'), findsNothing);

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();

    expect(picked, ['archive']);
    expect(find.text('Archive'), findsNothing);
  });

  testWidgets('paints destructive entries in the error color', (tester) async {
    await tester.pumpWidget(app());
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();

    final cs = Theme.of(tester.element(find.byType(OverflowMenuButton)))
        .colorScheme;
    expect(tester.widget<Icon>(find.byIcon(Icons.delete)).color, cs.error);
    expect(tester.widget<Text>(find.text('Delete')).style?.color, cs.error);
    expect(tester.widget<Text>(find.text('Archive')).style, isNull);
  });

  testWidgets('a second tap closes the menu', (tester) async {
    await tester.pumpWidget(app());

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Archive'), findsNothing);
  });
}
