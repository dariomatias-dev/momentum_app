import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

late BuildContext _context;

Widget _app() => MaterialApp(
  home: Scaffold(
    body: Builder(
      builder: (context) {
        _context = context;
        return const SizedBox();
      },
    ),
  ),
);

Future<List<String>?> _show(List<String> items) => showReorderSheet<String>(
  _context,
  title: 'Order',
  hint: 'Drag the handle',
  saveLabel: 'Save order',
  items: items,
  label: (item) => item,
  leading: (item) => const Icon(Icons.task_alt),
);

void main() {
  testWidgets('dragging a handle changes the saved order', (tester) async {
    await tester.pumpWidget(_app());
    final items = ['First', 'Second', 'Third'];

    final result = _show(items);
    await tester.pumpAndSettle();
    expect(find.text('Order'), findsOneWidget);
    expect(find.text('Drag the handle'), findsOneWidget);

    final handle = find.byIcon(Icons.drag_handle_rounded).first;
    final row = tester.getSize(find.byType(ListTile).first).height;
    final gesture = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 4; i++) {
      await gesture.moveBy(Offset(0, row / 3));
      await tester.pump(const Duration(milliseconds: 100));
    }
    await gesture.up();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save order'));
    await tester.pumpAndSettle();

    expect(await result, ['Second', 'First', 'Third']);
    expect(items, ['First', 'Second', 'Third']);
  });

  testWidgets('dismissing resolves to null', (tester) async {
    await tester.pumpWidget(_app());

    final result = _show(['First', 'Second']);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(await result, isNull);
  });

  testWidgets('a long list stays within the sheet height', (tester) async {
    await tester.pumpWidget(_app());

    _show([for (var i = 0; i < 40; i++) 'Item $i']).ignore();
    await tester.pumpAndSettle();

    final screen =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    expect(
      tester.getSize(find.byType(BottomSheet)).height,
      lessThanOrEqualTo(screen * reorderSheetMaxHeight + 48),
    );
    expect(find.text('Save order'), findsOneWidget);
  });
}
