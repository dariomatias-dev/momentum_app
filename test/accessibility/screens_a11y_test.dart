import 'package:app_ui/app_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievements_grid.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/habits/presentation/screens/habits_screen.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_pebble.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/stats/presentation/screens/stats_screen.dart';
import 'package:momentum/src/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:momentum/src/features/today/presentation/screens/today_screen.dart';

import '../helpers/app_data_overrides.dart';
import '../helpers/fixed_clock.dart';
import '../helpers/pump_golden.dart';
import '../helpers/sequential_id_generator.dart';
import '../helpers/use_window.dart';

// Some shapes never stop moving, so fixed frames instead of settling.
Future<void> _frames(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

// Targets the design draws smaller than 48 px. Each is listed here, so any
// other small target still fails. Like the targets cut by the edge of a list,
// which the guideline already skips, those cut by a pinned bar are skipped:
// they are partly scrolled out, not small.
class _TapTargets extends MinimumTapTargetGuideline {
  const new(this.exempt)
    : super(
        size: const Size(48, 48),
        link: 'https://support.google.com/accessibility/android/answer/7101858',
      );

  final List<RegExp> exempt;

  @override
  bool shouldSkipNode(SemanticsNode node) =>
      exempt.any((pattern) => pattern.hasMatch(node.label)) ||
      _cut(node) ||
      super.shouldSkipNode(node);

  static bool _cut(SemanticsNode node) {
    final clip = node.parentPaintClipRect;
    if (clip == null) return false;
    final rect = node.rect;
    return rect.top <= clip.top || rect.bottom >= clip.bottom;
  }
}

// The headline draws its captions translucent over a gradient, under 4.5:1.
class _Contrast extends MinimumTextContrastGuideline {
  const new(this.exempt);

  final List<RegExp> exempt;

  @override
  bool shouldSkipNode(SemanticsData data) =>
      exempt.any((pattern) => pattern.hasMatch(data.label)) ||
      super.shouldSkipNode(data);
}

void main() {
  final sample = SampleData(
    now: testNow,
    ids: SequentialIdGenerator(),
    texts: sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  );
  final tasks = sample.tasks();
  final habits = sample.habits();

  final exempt = [
    // Checklist items inside a task, 28 px high.
    for (final task in tasks)
      for (final item in task.subtasks)
        RegExp('^${RegExp.escape(item.title)}\$'),
    // The days of the history calendar, a dense grid.
    RegExp(r', (feito|folga|não concluído|concluído)$'),
    // The palette styles, 44 px high.
    RegExp('^(Fiel|Tonal|Vibrante|Expressiva),'),
    // Scrolled half behind the pinned title, so measured short.
    RegExp('^Lembretes\n'),
  ];

  final screens = <String, Widget Function()>{
    'today': () => Scaffold(
      body: TodayScreen(
        onNewTask: () {},
        onNewHabit: () {},
        habitBuilder: (habit) => HabitPebble(habit: habit, onOpen: () {}),
      ),
    ),
    'tasks': () => Scaffold(body: TasksScreen(onNewTask: () {})),
    'habits': () => Scaffold(
      body: HabitsScreen(onNewHabit: () {}, onOpenHabit: (_) {}),
    ),
    'habit detail': () => HabitDetailScreen(habitId: habits.first.id),
    'stats': () => Scaffold(
      body: StatsScreen(
        onOpenHabit: (_) {},
        achievementsBuilder: (items) => AchievementsGrid(achievements: items),
      ),
    ),
    'settings': () => const SettingsScreen(),
  };

  final faint = [RegExp(r'^Progresso de hoje$'), RegExp(r'^\d+ de \d+ itens$')];

  Future<void> pump(
    WidgetTester tester,
    Widget screen, {
    Brightness brightness = Brightness.light,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      screen,
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), brightness),
      ),
      surfaceSize: phoneWindow,
      overrides: [
        ...appDataOverrides(tasks: tasks, habits: habits),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
      ],
    );
    await ProviderScope.containerOf(tester.element(find.byWidget(screen)))
        .read(appDataProvider.future);
    await _frames(tester);
  }

  // What is below the fold is only built once scrolled to.
  Future<void> toTheEnd(WidgetTester tester) async {
    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -5000),
    );
    await _frames(tester);
  }

  for (final MapEntry(key: name, value: build) in screens.entries) {
    group(name, () {
      for (final brightness in Brightness.values) {
        testWidgets('meets the guidelines, ${brightness.name}', (tester) async {
          final semantics = tester.ensureSemantics();
          await pump(tester, build(), brightness: brightness);

          Future<void> check() async {
            await expectLater(tester, meetsGuideline(_TapTargets(exempt)));
            await expectLater(
              tester,
              meetsGuideline(labeledTapTargetGuideline),
            );
            await expectLater(tester, meetsGuideline(_Contrast(faint)));
          }

          await check();
          await toTheEnd(tester);
          await check();
          semantics.dispose();
        });
      }

      testWidgets('fits text twice as large', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        // An overflow while laying out fails the test.
        await pump(tester, build());
        await toTheEnd(tester);
      });

      testWidgets('shows without animations', (tester) async {
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            const FakeAccessibilityFeatures(disableAnimations: true);
        addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
        );

        await pump(tester, build());

        expect(find.byType(CustomScrollView), findsOneWidget);
      });
    });
  }
}
