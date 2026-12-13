import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/task_editor_sheet.dart';

import 'helpers/app_data_overrides.dart';
import 'helpers/fake_habit_repository.dart';
import 'helpers/fake_key_value_storage.dart';
import 'helpers/fake_system_colors.dart';
import 'helpers/fake_task_repository.dart';
import 'helpers/pump_app.dart';
import 'helpers/pump_golden.dart';
import 'helpers/settle_toast.dart';
import 'helpers/use_window.dart';

const _cancelLabels = {
  'en': 'Cancel',
  'es': 'Cancelar',
  'pt': 'Cancelar',
  'zh': '取消',
};

void main() {
  group('MomentumApp', () {
    testWidgets('builds inside a ProviderScope', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(HomeShell), findsOneWidget);
    });

    testWidgets('uses Momentum as the app title', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));

      final title = tester.widget<Title>(find.byType(Title));
      expect(title.title, 'Momentum');

      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.debugShowCheckedModeBanner, isFalse);
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('translates the Material widgets in $locale', (tester) async {
        tester.platformDispatcher.localesTestValue = [locale];
        addTearDown(tester.platformDispatcher.clearLocalesTestValue);

        await tester.pumpWidget(const ProviderScope(child: MomentumApp()));
        final context = tester.element(find.byType(HomeShell));

        expect(tester.takeException(), isNull);
        expect(
          MaterialLocalizations.of(context).cancelButtonLabel,
          _cancelLabels[locale.languageCode],
        );
      });
    }
  });

  group('settings', () {
    late ProviderContainer container;

    Future<SettingsViewModel> pump(WidgetTester tester) async {
      container = ProviderContainer(
        overrides: [
          keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
          taskRepositoryProvider.overrideWithValue(FakeTaskRepository()),
          habitRepositoryProvider.overrideWithValue(FakeHabitRepository()),
          systemColorsProvider.overrideWithValue(
            FakeSystemColors(() async => const Color(0xFF006600)),
          ),
        ],
      );
      addTearDown(container.dispose);
      await container.read(systemAccentProvider.notifier).load();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MomentumApp(),
        ),
      );
      final settings = container.read(settingsViewModelProvider.notifier);
      return settings;
    }

    MaterialApp app(WidgetTester tester) =>
        tester.widget(find.byType(MaterialApp));
    BuildContext inside(WidgetTester tester) =>
        tester.element(find.byType(HomeShell));
    Color primaryOf(Color seed) =>
        AppTheme.scheme(seed, Brightness.light).primary;

    testWidgets('the seed, or the system accent, colors the app', (
      tester,
    ) async {
      final settings = await pump(tester);
      final first = app(tester).theme;

      settings.setSeed(SeedPalette.rose);
      await tester.pump();

      expect(app(tester).theme, isNot(same(first)));

      settings.setUseDynamicColor(value: true);
      await tester.pump();

      expect(
        app(tester).theme!.colorScheme.primary,
        primaryOf(const Color(0xFF006600)),
      );
    });

    testWidgets('the brightness follows the choice', (tester) async {
      (await pump(tester)).setThemeMode(ThemePreference.dark);
      await tester.pumpAndSettle();

      expect(app(tester).themeMode, ThemeMode.dark);
      expect(Theme.of(inside(tester)).brightness, Brightness.dark);
    });

    testWidgets('turning haptics off keeps the theme', (tester) async {
      final settings = await pump(tester);
      final first = app(tester).theme;

      settings.setHaptics(value: false);
      await tester.pump();

      expect(app(tester).theme, same(first));
      expect(
        tester.widget<HapticScope>(find.byType(HapticScope)).enabled,
        isFalse,
      );
    });

    testWidgets('motion is reduced by the setting or by the system', (
      tester,
    ) async {
      final settings = await pump(tester);
      expect(MotionScope.reducedOf(inside(tester)), isFalse);

      settings.setReduceMotion(value: true);
      await tester.pump();
      expect(MotionScope.reducedOf(inside(tester)), isTrue);

      settings.setReduceMotion(value: false);
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await tester.pump();
      expect(MotionScope.reducedOf(inside(tester)), isTrue);
    });
  });

  group('a first task', () {
    // Some shapes never stop moving, so fixed frames instead of settling.
    Future<void> settle(WidgetTester tester) async {
      for (var frame = 0; frame < 20; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('is created from the welcome, edited and completed', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      useWindow(tester, const Size(393, 873));
      final container = ProviderContainer(overrides: appDataOverrides());
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MomentumApp(),
        ),
      );
      await settle(tester);
      expect(find.text('Bem-vindo ao Momentum'), findsOneWidget);
      List<Task> tasks() => container.read(allTasksProvider);

      await tester.tap(find.text('Primeira tarefa'));
      await settle(tester);
      await tester.enterText(find.byType(TextField).first, 'Escrever testes');
      await tester.pump();
      await tester.ensureVisible(find.text('Adicionar'));
      await settle(tester);
      await tester.tap(find.text('Adicionar'));
      await settle(tester);

      expect(find.text('Escrever testes'), findsOneWidget);
      expect(tasks().single.title, 'Escrever testes');

      await tester.tap(find.text('Escrever testes'));
      await settle(tester);
      expect(find.text('Editar tarefa'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await settle(tester);

      await tester.tap(
        find.bySemanticsLabel(RegExp('Escrever testes, prioridade')),
      );
      await settle(tester);
      expect(tasks().single.isDone, isTrue);
      expect(find.text('Dia completo! Você manteve o ritmo.'), findsOneWidget);
      await settleToast(tester);
      semantics.dispose();
    });

    testWidgets('can be started from the create button', (tester) async {
      tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      useWindow(tester);
      final container = ProviderContainer(overrides: appDataOverrides());
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MomentumApp(),
        ),
      );
      await settle(tester);

      await tester.tap(find.byTooltip('Criar'));
      await settle(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(FabMenu),
          matching: find.text('Nova tarefa'),
        ),
      );
      await settle(tester);

      expect(find.byType(TaskEditorSheet), findsOneWidget);
    });
  });

  group('test helpers', () {
    testWidgets('pumpApp wraps the child in a ProviderScope', (tester) async {
      await pumpApp(tester, const Text('child'));

      expect(find.text('child'), findsOneWidget);
      expect(find.byType(ProviderScope), findsOneWidget);
    });

    testWidgets('pumpGolden renders at the phone size', (tester) async {
      await pumpGolden(tester, const Scaffold(), theme: ThemeData());

      expect(tester.view.physicalSize, goldenPhoneSize);
      expect(tester.view.devicePixelRatio, 1);
    });
  });
}
