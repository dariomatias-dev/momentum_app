import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Counter extends StatefulWidget {
  const new();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int _count = 0;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => setState(() => _count++),
    child: Text('count $_count'),
  );
}

void main() {
  testWidgets('a page keeps its state off screen', (tester) async {
    final controller = PageController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PageView(
            controller: controller,
            children: const [
              PageKeepAlive(child: _Counter()),
              SizedBox(),
              SizedBox(),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('count 0'));
    controller.jumpToPage(2);
    await tester.pumpAndSettle();
    controller.jumpToPage(0);
    await tester.pumpAndSettle();

    expect(find.text('count 1'), findsOneWidget);
  });
}
