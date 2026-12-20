/// The one walk through the app that every video shows.
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_pebble.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import 'demo.dart';

/// Runs between the start and stop cues. A device that changes shape does so
/// in [onTasks], halfway, and in [onDone], back where it began.
Future<void> runTour(
  WidgetTester tester,
  ProviderContainer container, {
  Future<void> Function()? onTasks,
  Future<void> Function()? onDone,
}) async {
  await tester.cue('start');
  // A moment on the first screen before anything moves.
  await tester.pause();

  // A counted habit takes a step, a task is done and brought back.
  await tester.show(find.widgetWithText(HabitPebble, 'Beber água'));
  await tester.show(find.byType(ShapeCheck).first);
  await tester.show(find.text('Desfazer'));

  // A task made from the create button, typed as a person would.
  await tester.touch(find.byTooltip('Criar'));
  await tester.touch(find.text('Nova tarefa').last);
  await tester.type(find.byType(TextField).first, 'Regar as plantas');
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pause();

  await tester.goTo('Tarefas');
  await onTasks?.call();
  await tester.goTo('Hábitos');
  await tester.show(find.text('Ler 20 páginas'));
  expect(find.byType(HabitDetailScreen), findsOneWidget);
  await tester.binding.handlePopRoute();
  await tester.pause();

  await tester.goTo('Estatísticas');
  await tester.scroll(500);
  await tester.pause();

  // The whole app takes another color and turns dark.
  await tester.touch(find.byTooltip('Ajustes'));
  await tester.show(find.widgetWithText(SwatchButton, 'Violeta'));
  await tester.show(find.text('Escuro'));
  await tester.binding.handlePopRoute();
  await tester.pause();
  await tester.goTo('Hoje');
  final dark = container.read(settingsViewModelProvider);
  expect(dark.themeMode, ThemePreference.dark);
  expect(dark.seed, SeedPalette.violet);

  // Back to the first look, so the preview repeats without a jump.
  await tester.touch(find.byTooltip('Ajustes'));
  await tester.show(find.widgetWithText(SwatchButton, 'Azul'));
  await tester.show(find.text('Claro'));
  await tester.binding.handlePopRoute();
  await tester.pause();
  await onDone?.call();
  await tester.pause(const Duration(seconds: 2));
  await tester.cue('stop');

  final restored = container.read(settingsViewModelProvider);
  expect(restored.themeMode, ThemePreference.light);
  expect(restored.seed, SeedPalette.blue);
}
