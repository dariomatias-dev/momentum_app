import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/checklist_field.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  late List<String> calls;

  Future<void> pump(WidgetTester tester, [List<Subtask> items = const []]) {
    calls = [];
    return pumpApp(
      tester,
      Scaffold(
        body: ChecklistField(
          items: items,
          onAdd: (title) => calls.add('add $title'),
          onToggle: (id) => calls.add('toggle $id'),
          onRemove: (id) => calls.add('remove $id'),
        ),
      ),
    );
  }

  bool focused(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus;

  testWidgets('adds on the keyboard key, keeping the focus', (tester) async {
    await pump(tester);

    for (final title in ['one', 'two']) {
      await tester.enterText(find.byType(TextField), title);
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pump();

      expect(focused(tester), isTrue);
    }

    expect(calls, ['add one', 'add two']);
  });

  testWidgets('offers a button while there is something to add', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byTooltip('Add'), findsNothing);
    await tester.enterText(find.byType(TextField), '  ');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(find.byTooltip('Add'), findsNothing);
    expect(calls, isEmpty);

    await tester.enterText(find.byType(TextField), 'one');
    await tester.pump();
    await tester.tap(find.byTooltip('Add'));

    expect(calls, ['add one']);
    await tester.tapAt(const Offset(10, 500));
    await tester.pump();
    expect(focused(tester), isFalse);
  });

  testWidgets('checks and removes the items', (tester) async {
    await pump(tester, const [
      Subtask(id: 'a', title: 'milk', done: true),
      Subtask(id: 'b', title: 'bread'),
    ]);
    expect(
      tester.widget<Text>(find.text('milk')).style?.decoration,
      TextDecoration.lineThrough,
    );

    await tester.tap(find.byType(Checkbox).last);
    await tester.tap(find.byTooltip('Remove item').first);

    expect(calls, ['toggle b', 'remove a']);
  });
}
