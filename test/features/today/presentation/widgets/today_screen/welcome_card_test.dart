import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/welcome_card.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/settle_toast.dart';

void main() {
  testWidgets('offers to start, or to explore with example data', (
    tester,
  ) async {
    final started = <String>[];
    final card = Scaffold(
      body: SingleChildScrollView(
        child: WelcomeCard(
          onNewTask: () => started.add('task'),
          onNewHabit: () => started.add('habit'),
        ),
      ),
    );
    final container = await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(),
    );
    expect(find.text('Welcome to Momentum'), findsOneWidget);

    await tester.tap(find.text('First task'));
    await tester.tap(find.text('New habit'));
    await tester.tap(find.text('Explore with example data'));
    await tester.pump();

    expect(started, ['task', 'habit']);
    expect(container.read(allHabitsProvider), hasLength(5));
    expect(container.read(allTasksProvider).first.title, isNotEmpty);
    expect(find.text('Example data loaded. Explore freely!'), findsOneWidget);
    await settleToast(tester);
  });
}
