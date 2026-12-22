import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/create_fab.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/use_window.dart';

const _unfolded = Size(841, 1000);

void main() {
  testWidgets('unfolding and folding keeps tab, scroll and sheet', (
    tester,
  ) async {
    useWindow(tester);
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    await pumpApp(
      tester,
      HomeShell(
        pages: [
          for (final destination in HomeDestination.values)
            if (destination == HomeDestination.habits)
              ListView(
                controller: scroll,
                children: const [SizedBox(height: 3000)],
              )
            else
              Text(destination.name),
        ],
      ),
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(HomeShell)),
    );
    container.read(homeTabProvider.notifier).select(HomeDestination.habits);
    await tester.pumpAndSettle();
    scroll.jumpTo(700);
    showModalBottomSheet<void>(
      context: tester.element(find.byType(HomeShell)),
      builder: (_) => const Text('sheet'),
    );
    await tester.pumpAndSettle();

    for (final (size, compact) in [(_unfolded, false), (phoneWindow, true)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();

      expect(
        find.byType(NavigationRail),
        compact ? findsNothing : findsOneWidget,
      );
      expect(
        find.byType(AppNavigationBar),
        compact ? findsOneWidget : findsNothing,
      );
      expect(find.byType(CreateFab), compact ? findsOneWidget : findsNothing);
      expect(container.read(homeTabProvider), HomeDestination.habits);
      expect(scroll.offset, 700);
      expect(find.text('sheet'), findsOneWidget);
    }
  });

  testWidgets('the rail changes tab and starts a task or a habit', (
    tester,
  ) async {
    // The empty habits screen never stops moving.
    Future<void> frames(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    useWindow(tester, _unfolded);
    final started = <String>[];
    await pumpApp(
      tester,
      HomeShell(
        onNewTask: () => started.add('task'),
        onNewHabit: () => started.add('habit'),
      ),
    );

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        // The rail hides the labels of the tabs not shown, so the icon is
        // what takes the tap.
        matching: find.byIcon(HomeDestination.habits.icon),
      ),
    );
    await frames(tester);
    expect(
      tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex,
      HomeDestination.habits.index,
    );

    for (final item in ['New task', 'New habit']) {
      await tester.tap(find.byTooltip('Create'));
      await frames(tester);
      await tester.tap(find.text(item));
      await frames(tester);
    }
    // The button closes a menu it opened.
    await tester.tap(find.byTooltip('Create'));
    await frames(tester);
    await tester.tap(find.byTooltip('Create'));
    await frames(tester);

    expect(find.text('New task'), findsNothing);
    expect(started, ['task', 'habit']);
  });

  testWidgets('a short window scrolls the rail', (tester) async {
    useWindow(tester, const Size(915, 412));

    await pumpApp(tester, const HomeShell());

    expect(
      tester.widget<NavigationRail>(find.byType(NavigationRail)).scrollable,
      isTrue,
    );
  });
}
