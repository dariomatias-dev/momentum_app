import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('is announced as a header with its trailing widget', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(const SectionHeader('Today', trailing: Icon(Icons.sort))),
    );

    expect(
      tester.getSemantics(find.text('Today')),
      matchesSemantics(label: 'Today', isHeader: true),
    );
    expect(find.byIcon(Icons.sort), findsOneWidget);
    expect(
      tester.widget<SectionHeader>(find.byType(SectionHeader)).padding.top,
      AppSpacing.lgXlPlus,
    );
  });

  testWidgets('compact is tighter and takes a color', (tester) async {
    await tester.pumpWidget(
      _app(const SectionHeader.compact('Repeat', color: Colors.red)),
    );

    expect(tester.widget<Text>(find.text('Repeat')).style?.color, Colors.red);
    expect(
      tester.widget<SectionHeader>(find.byType(SectionHeader)).padding.top,
      AppSpacing.lgXl,
    );
  });
}
