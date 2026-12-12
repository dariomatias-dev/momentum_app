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

void main() {
  testWidgets('confirming resolves to true', (tester) async {
    await tester.pumpWidget(_app());

    final result = showConfirmDialog(
      _context,
      title: 'Open settings?',
      message: 'Notifications are off.',
      confirmLabel: 'Open',
      cancelLabel: 'Not now',
      icon: Icons.notifications_off,
    );
    await tester.pumpAndSettle();

    expect(find.text('Open settings?'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(await result, isTrue);
  });

  testWidgets('cancelling resolves to false', (tester) async {
    await tester.pumpWidget(_app());

    final result = confirmDiscard(
      _context,
      title: 'Discard changes?',
      message: 'What you typed will not be saved.',
      discardLabel: 'Discard',
      keepEditingLabel: 'Keep editing',
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.close_rounded), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();

    expect(await result, isFalse);
  });

  testWidgets('dismissing resolves to false', (tester) async {
    await tester.pumpWidget(_app());

    final result = confirmDiscard(
      _context,
      title: 'Discard changes?',
      message: 'What you typed will not be saved.',
      discardLabel: 'Discard',
      keepEditingLabel: 'Keep editing',
    );
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();

    expect(await result, isFalse);
  });

  testWidgets('destructive lists details in error colors', (tester) async {
    await tester.pumpWidget(_app());

    final result = confirmDestructive(
      _context,
      title: 'Delete habit?',
      message: 'This cannot be undone.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      details: const [
        (icon: Icons.history, text: '12 days of history'),
        (icon: Icons.alarm, text: '2 reminders'),
      ],
    );
    await tester.pumpAndSettle();

    final cs = Theme.of(tester.element(find.byType(AlertDialog))).colorScheme;
    expect(find.byType(IconLabel), findsNWidgets(2));
    expect(
      tester.widget<IconLabel>(find.byType(IconLabel).first).color,
      cs.error,
    );
    expect(
      tester.widget<ShapeIcon>(find.byType(ShapeIcon)).shape,
      MShape.burst,
    );
    expect(find.byIcon(Icons.delete_forever_rounded), findsNWidgets(2));

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });
}
