import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/create_fab.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/use_window.dart';

class _Page extends StatelessWidget {
  const new(this.name, this.builds);

  final String name;
  final Map<String, int> builds;

  @override
  Widget build(BuildContext context) {
    builds.update(name, (count) => count + 1, ifAbsent: () => 1);
    return Text(name);
  }
}

void main() {
  final builds = <String, int>{};
  late ProviderContainer container;
  setUp(builds.clear);

  Future<void> pump(WidgetTester tester, {bool placeholders = false}) async {
    await pumpApp(
      tester,
      placeholders
          ? const HomeShell()
          : HomeShell(
              pages: [
                for (final destination in HomeDestination.values)
                  _Page(destination.name, builds),
              ],
            ),
    );
    container = ProviderScope.containerOf(
      tester.element(find.byType(HomeShell)),
    );
  }

  HomeDestination tab() => container.read(homeTabProvider);

  Future<void> select(WidgetTester tester, HomeDestination destination) async {
    container.read(homeTabProvider.notifier).select(destination);
    await tester.pumpAndSettle();
  }

  testWidgets('swiping changes the page and the selected tab', (tester) async {
    await pump(tester);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();

    expect(tab(), HomeDestination.tasks);
    expect(find.text('tasks'), findsOneWidget);
  });

  testWidgets('selecting a tab shows its page, near or far', (tester) async {
    await pump(tester);

    await select(tester, HomeDestination.tasks);
    expect(find.text('tasks'), findsOneWidget);

    await select(tester, HomeDestination.stats);
    expect(find.text('stats'), findsOneWidget);
    // Going straight there builds nothing on the way.
    expect(builds.keys, isNot(contains('habits')));
  });

  testWidgets('a page is built once, however often it comes back', (
    tester,
  ) async {
    await pump(tester);

    for (final destination in [
      ...HomeDestination.values,
      ...HomeDestination.values.reversed,
    ]) {
      await select(tester, destination);
    }

    expect(builds, {'today': 1, 'tasks': 1, 'habits': 1, 'stats': 1});
  });

  testWidgets('starts on the selected tab', (tester) async {
    final scope = ProviderContainer();
    addTearDown(scope.dispose);
    scope.read(homeTabProvider.notifier).select(HomeDestination.habits);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: scope,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: HomeShell(
            pages: [
              for (final destination in HomeDestination.values)
                Text(destination.name),
            ],
          ),
        ),
      ),
    );

    expect(find.text('habits'), findsOneWidget);
  });

  testWidgets('keeps the task list at reading width', (tester) async {
    await pump(tester);
    expect(
      tester.widget<ReadableWidth>(find.byType(ReadableWidth)).maxWidth,
      AppBreakpoints.page,
    );

    await select(tester, HomeDestination.tasks);

    expect(
      tester
          .widgetList<ReadableWidth>(find.byType(ReadableWidth))
          .last
          .maxWidth,
      AppBreakpoints.readable,
    );
  });

  bool fabShown(WidgetTester tester) =>
      tester.widget<CreateFab>(find.byType(CreateFab)).visible;

  testWidgets('the create button hides over a list being read', (tester) async {
    useWindow(tester);
    await pumpApp(
      tester,
      HomeShell(
        pages: [
          for (final _ in HomeDestination.values)
            ListView(children: const [SizedBox(height: 3000)]),
        ],
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(fabShown(tester), isFalse);

    await tester.drag(find.byType(ListView), const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(fabShown(tester), isTrue);
  });

  testWidgets('there is no create button on the statistics', (tester) async {
    useWindow(tester);
    await pump(tester);
    expect(fabShown(tester), isTrue);

    await select(tester, HomeDestination.stats);

    expect(fabShown(tester), isFalse);
  });
}
