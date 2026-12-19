import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import 'helpers/app_harness.dart';

// One frame at 60 Hz.
const _budgetMillis = 16.0;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized()
    ..framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('frames stay on budget while the app is used', (tester) async {
    final container = await launchApp(tester);
    final now = DateTime.now();
    container.read(tasksViewModelProvider.notifier).replaceAll([
      for (var i = 0; i < 500; i++)
        Task(id: '$i', title: 'Tarefa $i', createdAt: now, due: now),
    ]);
    container.read(habitsViewModelProvider.notifier).replaceAll([
      for (var i = 0; i < 6; i++)
        Habit(id: '$i', name: 'Hábito $i', createdAt: now),
    ]);
    await tester.settle();

    // Checked at the end, so the report has every scenario.
    final slow = <String>[];

    Future<void> measure(String name, Future<void> Function() action) async {
      await binding.watchPerformance(action, reportKey: name);
      final summary = binding.reportData![name] as Map<String, dynamic>;
      for (final stage in ['build', 'rasterizer']) {
        final millis =
            summary['90th_percentile_frame_${stage}_time_millis'] as num;
        debugPrint('PERF $name $stage p90=${millis.toStringAsFixed(1)}ms');
        if (millis > _budgetMillis) slow.add('$name $stage ${millis}ms');
      }
    }

    await tester.openTab('Tarefas');
    await measure('scroll_tasks', () async {
      for (var fling = 0; fling < 5; fling++) {
        await tester.fling(
          find.byType(CustomScrollView).last,
          const Offset(0, -600),
          3000,
        );
        await tester.settle();
      }
    });

    await measure('switch_tabs', () async {
      for (final tab in ['Hábitos', 'Estatísticas', 'Hoje', 'Tarefas']) {
        await tester.openTab(tab);
      }
    });

    await tester.openTab('Hábitos');
    await measure('check_habit', () async {
      final glyphs = find.descendant(
        of: find.byType(HabitCard),
        matching: find.byType(HabitGlyph),
      );
      await tester.tapOn(glyphs.first);
      await tester.tapOn(glyphs.at(1));
    });

    // Only a profile build times what users get.
    if (kProfileMode) expect(slow, isEmpty);
  });
}
