@Tags(['parity'])
library;

import 'dart:io';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievements_grid.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

import '../../helpers/app_data_overrides.dart';
import '../../helpers/fake_notification_permission_service.dart';
import '../../helpers/fake_system_colors.dart';
import '../../helpers/fixed_clock.dart';
import '../../helpers/parity_comparator.dart';
import '../../helpers/sequential_id_generator.dart';

/// Folder of the reference images, relative to the package root.
const _referenceDir = 'test/golden/reference';

const _phone = Size(412, 915);

Future<void> _frames(WidgetTester tester, [int count = 25]) async {
  for (var frame = 0; frame < count; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    final basedir = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = ParityComparator(
      basedir.resolve('screens_parity_test.dart'),
      failuresBase: basedir.resolve('../'),
    );
    // Text in its real shapes, not the blocks the other tests draw.
    final bytes = File('packages/app_ui/assets/fonts/RobotoFlex.ttf')
        .readAsBytesSync();
    final loader = FontLoader(AppTypography.family)
      ..addFont(Future.syncValue(ByteData.sublistView(bytes)));
    await loader.load();
  });

  Future<void> boot(
    WidgetTester tester, {
    bool sample = true,
    bool dark = false,
    bool settle = true,
    Size size = _phone,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    tester.view.padding = const FakeViewPadding(top: 48, bottom: 32);
    addTearDown(tester.view.reset);
    // Real shadows instead of the outlines tests draw by default.
    debugDisableShadows = false;

    final data = SampleData(
      now: testNow,
      ids: SequentialIdGenerator(),
      texts: sampleTexts(lookupAppLocalizations(const Locale('pt'))),
    );
    final container = await bootstrap(
      overrides: [
        ...appDataOverrides(
          tasks: sample ? data.tasks() : const [],
          habits: sample ? data.habits() : const [],
        ),
        notificationPermissionServiceProvider.overrideWithValue(
          FakeNotificationPermissionService(
            NotificationPermissionStatus.granted,
          ),
        ),
        appVersionProvider.overrideWith((ref) async => '1.0'),
        // A device that has an accent, so the setting for it shows.
        systemColorsProvider.overrideWithValue(
          FakeSystemColors(() async => const Color(0xFF00897B)),
        ),
      ],
    );
    addTearDown(container.dispose);
    // The cards that depend on the hour and the weekday stay out.
    final today = Dates.dayOf(testNow);
    final settings = container.read(settingsViewModelProvider.notifier)
      ..dismissPlan(Dates.key(today))
      ..dismissSummary(Dates.key(Dates.startOfWeek(Dates.addDays(today, -1))));
    if (dark) settings.setThemeMode(ThemePreference.dark);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    if (settle) await _frames(tester);
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await _frames(tester);
  }

  Future<void> tab(WidgetTester tester, String label) => tap(
    tester,
    find.descendant(
      of: find.byType(AppNavigationBar),
      matching: find.text(label),
    ),
  );

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await _frames(tester);
  }

  Future<void> drag(WidgetTester tester, Finder finder, double by) async {
    await tester.drag(finder, Offset(0, by));
    await _frames(tester);
  }

  Future<void> snap(String name) async {
    if (!File('$_referenceDir/$name.png').existsSync()) return;
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../reference/$name.png'),
    );
  }

  // Each image is its own check, so one difference doesn't hide the others.
  void screens(String name, Future<void> Function(WidgetTester) run) {
    testWidgets(name, (tester) async {
      try {
        await run(tester);
      } finally {
        debugDisableShadows = true;
      }
    }, skip: !Directory(_referenceDir).existsSync());
  }

  screens('today', (tester) async {
    await boot(tester);
    await snap('01_today');
  });

  screens('end of the day page', (tester) async {
    await boot(tester);
    await drag(tester, find.byType(CustomScrollView).first, -3000);
    await snap('16_today_end');
  });

  screens('tasks', (tester) async {
    await boot(tester);
    await tab(tester, 'Tarefas');
    await snap('02_tasks');
  });

  screens('habits', (tester) async {
    await boot(tester);
    await tab(tester, 'Hábitos');
    await snap('03_habits');
  });

  screens('habit actions', (tester) async {
    await boot(tester);
    await tab(tester, 'Hábitos');
    await tester.longPress(find.text('Beber água'));
    await _frames(tester);
    await snap('18_habit_actions');
  });

  screens('habit detail', (tester) async {
    await boot(tester);
    await tab(tester, 'Hábitos');
    await tap(tester, find.text('Ler 20 páginas'));
    await snap('04_habit_detail');
  });

  screens('habit menu and deletion', (tester) async {
    await boot(tester);
    await tab(tester, 'Hábitos');
    await tap(tester, find.text('Ler 20 páginas'));
    await tap(tester, find.byTooltip('Mais opções'));
    await snap('20_habit_menu');
    await tap(tester, find.text('Excluir hábito'));
    await snap('21_delete_dialog');
  });

  screens('end of the habit detail', (tester) async {
    await boot(tester);
    await tab(tester, 'Hábitos');
    await tap(tester, find.text('Ler 20 páginas'));
    await drag(tester, find.byType(CustomScrollView).last, -3000);
    await snap('22_habit_detail_end');
  });

  screens('stats', (tester) async {
    await boot(tester);
    await tab(tester, 'Estatísticas');
    await snap('05_stats');
  });

  screens('achievements', (tester) async {
    await boot(tester);
    await tab(tester, 'Estatísticas');
    await tester.scrollUntilVisible(
      find.byType(AchievementsGrid),
      400,
      scrollable: find.byType(Scrollable).last,
    );
    await drag(tester, find.byType(CustomScrollView).last, -200);
    await snap('17_achievements');
  });

  screens('create menu and task editor', (tester) async {
    await boot(tester);
    await tap(tester, find.byTooltip('Criar'));
    await snap('06_fab_menu');
    await tap(tester, find.text('Nova tarefa').last);
    await snap('07_task_editor');
    await drag(tester, find.byType(SingleChildScrollView).last, -2000);
    await snap('19_task_editor_end');
  });

  screens('splash', (tester) async {
    await boot(tester, settle: false);
    await tester.pump(const Duration(milliseconds: 700));
    await snap('00_splash');
    await _frames(tester);
  });

  screens('swipe between tabs', (tester) async {
    await boot(tester);
    final gesture = await tester.startGesture(const Offset(300, 300));
    await gesture.moveBy(const Offset(-40, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-160, 0));
    await tester.pump();
    await snap('15_swipe');
    await gesture.up();
    await _frames(tester);
  });

  screens('welcome and settings', (tester) async {
    await boot(tester, sample: false);
    await snap('08_welcome');
    await tap(tester, find.byTooltip('Ajustes'));
    await snap('09_settings');
    await back(tester);
  });

  screens('completing and editing a task', (tester) async {
    await boot(tester);
    await tester.tap(
      find.bySemanticsLabel(
        RegExp('Estudar para a prova de inglês, prioridade'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 220));
    await snap('10_task_completing');
    await _frames(tester, 12);
    await snap('11_toast');
    await tap(tester, find.text('Fazer compras do mês'));
    await snap('14_task_edit');
    await _frames(tester, 40);
  });

  screens('dark', (tester) async {
    await boot(tester, dark: true);
    await snap('12_today_dark');
    await tab(tester, 'Hábitos');
    await snap('13_habits_dark');
  });

  for (final (name, size) in [
    ('tablet', const Size(800, 1280)),
    ('landscape', const Size(1280, 800)),
    ('phone_land', const Size(915, 412)),
  ]) {
    screens('$name layout', (tester) async {
      await boot(tester, size: size);
      await snap('${name}_1_today');
      await tap(tester, find.byTooltip('Ajustes'));
      await snap('${name}_5_settings');
      await back(tester);
      for (final (index, label, image) in [
        (2, 'Tarefas', 'tasks'),
        (3, 'Hábitos', 'habits'),
        (4, 'Estatísticas', 'stats'),
      ]) {
        await tap(tester, find.text(label).first);
        await snap('${name}_${index}_$image');
      }
      await tap(tester, find.text('Hoje').first);
      await tap(tester, find.byTooltip('Criar'));
      await tap(tester, find.text('Nova tarefa').last);
      await snap('${name}_6_editor');
    });
  }
}
