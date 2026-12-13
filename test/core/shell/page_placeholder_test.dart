import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_placeholder.dart';

void main() {
  testWidgets('each tab is named until its page exists', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await tester.pumpAndSettle();

    const names = ['Momentum', 'Tarefas', 'Hábitos', 'Estatísticas'];
    for (final destination in HomeDestination.values) {
      container.read(homeTabProvider.notifier).select(destination);
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(PagePlaceholder),
          matching: find.text(names[destination.index]),
        ),
        findsOneWidget,
      );
    }
  });
}
