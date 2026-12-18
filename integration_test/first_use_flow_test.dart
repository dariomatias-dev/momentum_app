import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';

import 'helpers/app_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a new install is filled with the examples and turns dark', (
    tester,
  ) async {
    final container = await launchApp(tester);
    expect(container.read(allTasksProvider), isEmpty);

    await tester.tapOn(find.text('Explorar com dados de exemplo'));
    expect(container.read(allTasksProvider), isNotEmpty);
    expect(container.read(allHabitsProvider), isNotEmpty);

    // Ending where the title bar stays, with the settings button in it.
    for (final tab in ['Hábitos', 'Estatísticas', 'Hoje', 'Tarefas']) {
      await tester.openTab(tab);
      expect(tester.takeException(), isNull, reason: tab);
    }

    await tester.tapOn(find.byTooltip('Ajustes'));
    await tester.tapInScreen(SettingsScreen, find.text('Escuro'));
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.dark,
    );
  });
}
