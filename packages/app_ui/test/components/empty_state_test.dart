import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) => MaterialApp(
  home: MotionScope(reduceMotion: true, child: Scaffold(body: child)),
);

void main() {
  testWidgets('explains the state around a shaped icon', (tester) async {
    await tester.pumpWidget(
      _app(
        const EmptyState(
          icon: Icons.inbox,
          title: 'Nothing here',
          message: 'Add a task to start.',
        ),
      ),
    );

    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text('Add a task to start.'), findsOneWidget);
    expect(find.byIcon(Icons.inbox), findsOneWidget);
    expect(find.byType(SpinningShape), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('takes an action and a custom graphic', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        EmptyState(
          icon: Icons.inbox,
          title: 'Nothing here',
          message: 'Add a task to start.',
          graphic: const Text('graphic'),
          action: FilledButton(
            onPressed: () => taps++,
            child: const Text('Add'),
          ),
        ),
      ),
    );

    expect(find.text('graphic'), findsOneWidget);
    expect(find.byType(SpinningShape), findsNothing);
    await tester.tap(find.text('Add'));
    expect(taps, 1);
  });
}
