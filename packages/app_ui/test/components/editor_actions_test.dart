import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('the primary action fills the width', (tester) async {
    var saved = 0;
    await tester.pumpWidget(
      _app(
        EditorActions(
          primaryLabel: 'Save',
          primaryIcon: Icons.check,
          onPrimary: () => saved++,
        ),
      ),
    );

    final button = find.bySubtype<FilledButton>();
    expect(button, findsOneWidget);
    expect(tester.getSize(button), const Size(800, EditorActions.height));

    await tester.tap(find.text('Save'));
    expect(saved, 1);
  });

  testWidgets('delete sits before the primary action', (tester) async {
    var deleted = 0;
    await tester.pumpWidget(
      _app(
        EditorActions(
          primaryLabel: 'Save',
          primaryIcon: Icons.check,
          onPrimary: null,
          onDelete: () => deleted++,
          deleteLabel: 'Delete',
        ),
      ),
    );

    expect(
      tester.getCenter(find.text('Delete')).dx,
      lessThan(tester.getCenter(find.text('Save')).dx),
    );
    final primary = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Save'),
        matching: find.bySubtype<FilledButton>(),
      ),
    );
    expect(primary.onPressed, isNull);

    await tester.tap(find.text('Delete'));
    expect(deleted, 1);
  });

  test('a delete button without a label is rejected', () {
    expect(
      () => EditorActions(
        primaryLabel: 'Save',
        primaryIcon: Icons.check,
        onPrimary: () {},
        onDelete: () {},
      ),
      throwsAssertionError,
    );
  });
}
