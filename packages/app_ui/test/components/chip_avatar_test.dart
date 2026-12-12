import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<Color?> color(WidgetTester tester, {required bool selected}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ChipAvatar(Icons.work, selected: selected)),
      ),
    );
    return tester.widget<Icon>(find.byIcon(Icons.work)).color;
  }

  testWidgets('takes the on-primary color when selected', (tester) async {
    final selected = await color(tester, selected: true);

    expect(
      selected,
      Theme.of(tester.element(find.byType(ChipAvatar))).colorScheme.onPrimary,
    );
  });

  testWidgets('inherits the chip color otherwise', (tester) async {
    expect(await color(tester, selected: false), isNull);
  });
}
