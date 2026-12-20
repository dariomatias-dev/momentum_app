import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(
  home: KeyboardFocusGuard(child: Scaffold(body: child)),
);

void _keyboard(WidgetTester tester, double height) =>
    tester.view.viewInsets = FakeViewPadding(bottom: height);

/// A screen that asks for focus the way an editor does.
class _Editor extends StatefulWidget {
  const new(this.node);

  final FocusNode node;

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) focusAfterEntrance(context, widget.node);
    });
  }

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: TextField(focusNode: widget.node));
}

void main() {
  testWidgets('dismissKeyboard removes the focus', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(_app(TextField(focusNode: node)));
    node.requestFocus();
    await tester.pump();

    dismissKeyboard();
    await tester.pump();

    expect(node.hasFocus, isFalse);
  });

  group('KeyboardFocusGuard', () {
    testWidgets('unfocuses a field when the keyboard closes', (tester) async {
      addTearDown(tester.view.resetViewInsets);
      final node = FocusNode();
      addTearDown(node.dispose);
      await tester.pumpWidget(_app(TextField(focusNode: node)));
      node.requestFocus();
      await tester.pump();

      _keyboard(tester, 300);
      await tester.pump();
      expect(node.hasFocus, isTrue);

      _keyboard(tester, 0);
      await tester.pump();
      expect(node.hasFocus, isFalse);
    });

    testWidgets('leaves other focused widgets alone', (tester) async {
      addTearDown(tester.view.resetViewInsets);
      final node = FocusNode();
      addTearDown(node.dispose);
      await tester.pumpWidget(
        _app(
          Focus(focusNode: node, child: const SizedBox.square(dimension: 10)),
        ),
      );
      node.requestFocus();
      await tester.pump();

      _keyboard(tester, 300);
      _keyboard(tester, 0);
      await tester.pump();

      expect(node.hasFocus, isTrue);
    });
  });

  group('focusAfterEntrance', () {
    testWidgets('waits for the route to finish entering', (tester) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      late BuildContext home;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              home = context;
              return const SizedBox();
            },
          ),
        ),
      );

      Navigator.of(home)
          .push(MaterialPageRoute<void>(builder: (_) => _Editor(node)))
          .ignore();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(node.hasFocus, isFalse);

      await tester.pumpAndSettle();
      expect(node.hasFocus, isTrue);
    });

    testWidgets('focuses at once on a settled route', (tester) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      late BuildContext home;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              home = context;
              return TextField(focusNode: node);
            },
          ),
        ),
      );

      focusAfterEntrance(home, node);
      await tester.pump();
      await tester.pump();

      expect(node.hasFocus, isTrue);
    });

    testWidgets('ignores a field that is gone', (tester) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      late BuildContext home;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              home = context;
              return const SizedBox();
            },
          ),
        ),
      );

      focusAfterEntrance(home, node);
      await tester.pump();

      expect(node.hasFocus, isFalse);
    });
  });
}
