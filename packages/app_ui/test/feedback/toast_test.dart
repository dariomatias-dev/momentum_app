import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

late BuildContext _context;

Widget _app() => MaterialApp(
  scaffoldMessengerKey: AppToast.messengerKey,
  navigatorKey: AppToast.navigatorKey,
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
  testWidgets('shows a message with its icon and hides it later', (
    tester,
  ) async {
    await tester.pumpWidget(_app());

    AppToast.show(_context, 'Saved', icon: Icons.check_rounded);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Saved'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(AppToast.visible.value, isTrue);

    await tester.pump(AppDurations.toastShort);
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
    expect(AppToast.visible.value, isFalse);
  });

  testWidgets('a new toast replaces the current one', (tester) async {
    await tester.pumpWidget(_app());

    AppToast.show(_context, 'First');
    await tester.pump();
    AppToast.show(_context, 'Second', tone: ToastTone.success);
    await tester.pumpAndSettle();

    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
  });

  testWidgets('an action keeps the toast longer and runs on tap', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    var ran = false;

    AppToast.show(
      _context,
      'Archived',
      actionLabel: 'Open',
      onAction: () => ran = true,
    );
    await tester.pumpAndSettle();
    await tester.pump(AppDurations.toastShort);
    expect(find.text('Archived'), findsOneWidget);

    await tester.tap(find.text('Open'));
    expect(ran, isTrue);
  });

  testWidgets('error shows a destructive toast', (tester) async {
    await tester.pumpWidget(_app());

    AppToast.error(_context, 'Failed');
    await tester.pumpAndSettle();

    expect(find.text('Failed'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
  });

  testWidgets('undoable restores and confirms', (tester) async {
    await tester.pumpWidget(_app());
    var undone = false;

    AppToast.undoable(
      _context,
      'Deleted',
      () => undone = true,
      undoLabel: 'Undo',
      restoredMessage: 'Restored',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(undone, isTrue);
    expect(find.text('Restored'), findsOneWidget);
  });

  testWidgets('styles from the navigator when the caller is gone', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    final gone = _context;
    await tester.pumpWidget(
      MaterialApp(
        scaffoldMessengerKey: AppToast.messengerKey,
        navigatorKey: AppToast.navigatorKey,
        home: const Scaffold(),
      ),
    );

    AppToast.show(gone, 'Still shown');
    await tester.pumpAndSettle();

    expect(find.text('Still shown'), findsOneWidget);
  });

  testWidgets('does nothing without a messenger', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            _context = context;
            return const SizedBox();
          },
        ),
      ),
    );

    AppToast.show(_context, 'Nowhere');
    await tester.pump();

    expect(find.text('Nowhere'), findsNothing);
  });
}
