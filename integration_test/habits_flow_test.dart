import 'package:app_ui/app_ui.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/streak_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';

import '../test/helpers/fake_key_value_storage.dart';

// Some shapes never stop moving, so fixed frames instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a day off keeps the streak of a finished counter', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final semantics = tester.ensureSemantics();
    // A Sunday; the test goes on two days later.
    var now = DateTime(2026, 12, 6, 10);
    final first = now;
    // Real storage code on a database in memory: the data of whoever uses
    // this device is left alone.
    final container = await bootstrap(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(NativeDatabase.memory());
          ref.onDispose(database.close);
          return database;
        }),
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await _settle(tester);

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await _settle(tester);
      await tester.tap(finder);
      await _settle(tester);
    }

    Future<Habit> stored() async {
      await container.read(habitsViewModelProvider.notifier).flush();
      return (await container.read(habitRepositoryProvider).loadAll()).single;
    }

    await tap(find.byTooltip('Criar'));
    await tap(
      find.descendant(
        of: find.byType(FabMenu),
        matching: find.text('Novo hábito'),
      ),
    );
    for (var step = 1; step < 8; step++) {
      await tap(find.byTooltip('Aumentar meta'));
    }
    await tester.enterText(find.byType(TextField).last, 'copos');
    await tester.ensureVisible(find.byType(TextField).first);
    await _settle(tester);
    await tester.enterText(find.byType(TextField).first, 'Beber água');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);
    expect((await stored()).target, 8);

    await tap(
      find.descendant(
        of: find.byType(AppNavigationBar),
        matching: find.text('Hábitos'),
      ),
    );
    final glyph = find.descendant(
      of: find.byType(HabitCard),
      matching: find.byType(HabitGlyph),
    );
    for (var glass = 0; glass < 8; glass++) {
      await tap(glyph);
    }
    expect((await stored()).isDoneOn(first), isTrue);

    now = DateTime(2026, 12, 8, 10);
    container.invalidate(currentDayProvider);
    await _settle(tester);
    await tap(find.text('Beber água'));

    int streak() => tester
        .widget<AnimatedNumber>(
          find.descendant(
            of: find.byType(StreakSection),
            matching: find.byType(AnimatedNumber),
          ),
        )
        .value
        .toInt();
    expect(streak(), 0);

    final yesterday = DateTime(2026, 12, 7);
    final l10n = lookupAppLocalizations(const Locale('pt'));
    await tester.ensureVisible(find.byType(CalendarHeatmap));
    await _settle(tester);
    tester.semantics.longPress(
      find.semantics.byLabel(l10n.habitDayOpen(l10n.dayMonth(yesterday))),
    );
    await _settle(tester);

    expect((await stored()).isSkippedOn(yesterday), isTrue);
    await tester.ensureVisible(find.byType(StreakSection));
    await _settle(tester);
    expect(streak(), 1);
    semantics.dispose();
  });
}
