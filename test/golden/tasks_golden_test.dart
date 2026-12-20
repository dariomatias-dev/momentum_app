@Tags(['golden'])
library;

import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/task_editor_sheet.dart';

import '../helpers/app_data_overrides.dart';
import '../helpers/fixed_clock.dart';
import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';
import '../helpers/sequential_id_generator.dart';
import '../helpers/use_window.dart';

// Past the delayed entrances and their animations. Some shapes never stop,
// so there is no settling.
Future<void> settle(WidgetTester tester) async {
  for (var frame = 0; frame < 30; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final tasks = SampleData(
    now: testNow,
    ids: SequentialIdGenerator(),
    texts: sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  ).tasks();

  Future<void> pump(
    WidgetTester tester, {
    Brightness brightness = Brightness.light,
  }) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await pumpGolden(
      tester,
      Scaffold(body: TasksScreen(onNewTask: () {})),
      theme: AppTheme.build(
        AppTheme.scheme(const Color(0xFF0B57D0), brightness),
      ),
      surfaceSize: phoneWindow,
      overrides: appDataOverrides(tasks: tasks),
    );
    await ProviderScope.containerOf(tester.element(find.byType(TasksScreen)))
        .read(appDataProvider.future);
    await settle(tester);
  }

  Future<void> matches(String name, [Type type = TasksScreen]) => expectLater(
    goldenImage(find.byType(type)),
    matchesGoldenFile('goldens/tasks_$name.png'),
  );

  Future<void> openEditor(WidgetTester tester, [Task? task]) async {
    unawaited(
      showTaskEditor(tester.element(find.byType(TasksScreen)), task: task),
    );
    await settle(tester);
  }

  for (final brightness in Brightness.values) {
    testWidgets('the list, ${brightness.name}', (tester) async {
      await pump(tester, brightness: brightness);

      await matches(brightness.name);
    });
  }

  testWidgets('the editor of a new task', (tester) async {
    await pump(tester);

    await openEditor(tester);

    await matches('editor_new', MaterialApp);
  });

  testWidgets('the editor of a task, top and end', (tester) async {
    await pump(tester);

    // The one with notes, a time and a checklist.
    await openEditor(tester, tasks.first);
    await matches('editor_edit', MaterialApp);

    await tester.drag(
      find.byType(SingleChildScrollView).last,
      const Offset(0, -2000),
    );
    await settle(tester);
    await matches('editor_end', MaterialApp);
  });
}
