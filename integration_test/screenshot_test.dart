import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import 'helpers/app_harness.dart';

// The themes to capture, and what tells apart two runs on the same device.
const _themes = String.fromEnvironment('THEMES', defaultValue: 'light');
const _suffix = String.fromEnvironment('SUFFIX');

/// Stops on each screen long enough for `scripts/media/screenshots.sh` to
/// capture the device, which is what shows its status bar.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized().framePolicy =
      LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  // Each theme from a fresh start, so no list begins where another was left.
  for (final theme in _themes.split(',')) {
    testWidgets('shows every screen, $theme', (tester) async {
      await _capture(tester, theme);
    });
  }
}

Future<void> _capture(WidgetTester tester, String theme) async {
  final container = await launchApp(
    tester,
    clock: () => DateTime(2026, 12, 8, 10),
  );
  container.read(sampleLoaderProvider)(
    sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  );
  // Past the celebration of what the examples already reached.
  for (var second = 0; second < 8; second++) {
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> shot(String name) async {
    await tester.settle();
    debugPrint('SHOT $name');
    for (var frame = 0; frame < 30; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  // The system's way back, as the button is named in the app's language.
  Future<void> back() async {
    await tester.binding.handlePopRoute();
    await tester.settle();
  }

  container
      .read(settingsViewModelProvider.notifier)
      .setThemeMode(ThemePreference.values.byName(theme));
  final end = '_$theme$_suffix';

  await tester.openTab('Hoje');
  await shot('today$end');
  await tester.openTab('Tarefas');
  await shot('tasks$end');
  await tester.openTab('Hábitos');
  await shot('habits$end');
  await tester.tapOn(find.text('Ler 20 páginas'));
  expect(find.byType(HabitDetailScreen), findsOneWidget);
  await shot('habit_detail$end');
  await back();
  await tester.openTab('Estatísticas');
  await shot('stats$end');
  await tester.tapOn(find.byTooltip('Ajustes'));
  await shot('settings$end');
  await back();
}
