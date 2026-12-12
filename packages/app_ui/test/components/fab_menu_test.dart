import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Harness extends StatefulWidget {
  const new({this.reduce = false});

  final bool reduce;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  bool visible = true;
  final picked = <String>[];

  void hide() => setState(() => visible = false);

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: MotionScope(
      reduceMotion: widget.reduce,
      child: Scaffold(
        body: FabMenu(
          visible: visible,
          tooltip: 'Create',
          closeTooltip: 'Close',
          closeLabel: 'Close menu',
          items: [
            for (final name in ['Habit', 'Task'])
              FabMenuItem(
                icon: Icons.add_task,
                label: name,
                onPressed: () => picked.add(name),
              ),
          ],
        ),
      ),
    ),
  );
}

_HarnessState _state(WidgetTester tester) =>
    tester.state<_HarnessState>(find.byType(_Harness));

Finder get _toggle => find.byIcon(Icons.add_rounded);

Future<void> _open(WidgetTester tester) async {
  await tester.tap(_toggle);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('opens and closes from the FAB', (tester) async {
    await tester.pumpWidget(const _Harness());
    expect(find.text('Task'), findsNothing);
    expect(find.byTooltip('Create'), findsOneWidget);

    await _open(tester);
    expect(find.text('Habit'), findsOneWidget);
    expect(find.text('Task'), findsOneWidget);
    expect(find.byTooltip('Close'), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Close menu')),
      matchesSemantics(
        label: 'Close menu',
        tooltip: 'Close',
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
        hasTapAction: true,
      ),
    );

    await tester.tap(_toggle);
    await tester.pumpAndSettle();
    expect(find.text('Task'), findsNothing);
  });

  testWidgets('picking an action closes the menu and runs it', (tester) async {
    await tester.pumpWidget(const _Harness());
    await _open(tester);

    await tester.tap(find.text('Task'));
    await tester.pumpAndSettle();

    expect(_state(tester).picked, ['Task']);
    expect(find.text('Habit'), findsNothing);
  });

  testWidgets('tapping the scrim closes it', (tester) async {
    await tester.pumpWidget(const _Harness());
    await _open(tester);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.text('Task'), findsNothing);
  });

  testWidgets('the back gesture closes it', (tester) async {
    await tester.pumpWidget(const _Harness());
    await _open(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Task'), findsNothing);
  });

  testWidgets('hiding the FAB closes it', (tester) async {
    await tester.pumpWidget(const _Harness());
    await _open(tester);

    _state(tester).hide();
    await tester.pumpAndSettle();

    expect(find.text('Task'), findsNothing);
  });

  testWidgets('opens and closes at once when motion is reduced', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness(reduce: true));

    await tester.tap(_toggle);
    await tester.pump();
    expect(find.text('Task'), findsOneWidget);

    await tester.tap(_toggle);
    await tester.pump();
    expect(find.text('Task'), findsNothing);
  });

  testWidgets('rebuilds an entry whose position changes', (tester) async {
    Widget menu(List<String> names) => MaterialApp(
      home: Scaffold(
        body: FabMenu(
          visible: true,
          tooltip: 'Create',
          closeTooltip: 'Close',
          closeLabel: 'Close menu',
          items: [
            for (final name in names)
              FabMenuItem(icon: Icons.add_task, label: name, onPressed: () {}),
          ],
        ),
      ),
    );
    await tester.pumpWidget(menu(['Task']));
    await _open(tester);

    await tester.pumpWidget(menu(['Task', 'Habit']));
    await tester.pumpAndSettle();

    expect(find.text('Habit'), findsOneWidget);
  });
}
