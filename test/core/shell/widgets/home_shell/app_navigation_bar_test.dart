import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_placeholder.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Pages without endless animations, so the tests can settle.
    await pumpApp(
      tester,
      HomeShell(
        pages: [
          for (final destination in HomeDestination.values)
            PagePlaceholder(destination: destination),
        ],
      ),
    );
  }

  Rect indicator(WidgetTester tester) =>
      tester.getRect(find.byKey(AppNavigationBar.indicatorKey));

  Finder destination(String name) => find.descendant(
    of: find.byType(AppNavigationBar),
    matching: find.text(name),
  );

  testWidgets('the indicator follows a swipe and stretches', (tester) async {
    await pump(tester);
    expect(indicator(tester).center.dx, 50);
    expect(indicator(tester).width, AppNavigationBar.indicatorSize.width);

    tester.widget<PageView>(find.byType(PageView)).controller!.jumpTo(200);
    await tester.pump();

    expect(indicator(tester).center.dx, 100);
    expect(
      indicator(tester).width,
      AppNavigationBar.indicatorSize.width +
          100 * AppNavigationBar.indicatorStretch,
    );
  });

  testWidgets('tapping a destination goes to its page', (tester) async {
    await pump(tester);

    await tester.tap(destination('Tasks'));
    await tester.pumpAndSettle();

    expect(
      ProviderScope.containerOf(tester.element(find.byType(HomeShell)))
          .read(homeTabProvider),
      HomeDestination.tasks,
    );
    expect(indicator(tester).center.dx, 150);
  });

  testWidgets('each destination is announced, the shown one as selected', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);

    for (final name in ['Today', 'Tasks', 'Habits', 'Stats']) {
      expect(
        tester.getSemantics(destination(name)),
        isSemantics(
          label: name,
          isButton: true,
          hasTapAction: true,
          isSelected: name == 'Today',
        ),
      );
    }
    semantics.dispose();
  });
}
