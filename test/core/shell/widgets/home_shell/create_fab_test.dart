import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/create_fab.dart';

import '../../../../helpers/pump_app.dart';
import '../../../../helpers/use_window.dart';

void main() {
  testWidgets('the menu starts a task or a habit', (tester) async {
    useWindow(tester);
    final started = <String>[];
    await pumpApp(
      tester,
      HomeShell(
        onNewTask: () => started.add('task'),
        onNewHabit: () => started.add('habit'),
      ),
    );

    for (final item in ['New task', 'New habit']) {
      await tester.tap(find.byTooltip('Create'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: find.byType(FabMenu), matching: find.text(item)),
      );
      await tester.pumpAndSettle();
    }

    expect(started, ['task', 'habit']);
  });

  testWidgets('it moves up for a toast', (tester) async {
    useWindow(tester);
    await pumpApp(tester, const HomeShell());
    double margin() =>
        tester.widget<FabMenu>(find.byType(FabMenu)).margin.bottom;
    final resting = margin();

    AppToast.visible.value = true;
    addTearDown(() => AppToast.visible.value = false);
    await tester.pump();

    expect(margin(), resting + CreateFab.toastClearance);
  });
}
