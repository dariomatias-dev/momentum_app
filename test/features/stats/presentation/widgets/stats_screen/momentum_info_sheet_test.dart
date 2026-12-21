import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/momentum_card.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('the card explains what the score is made of', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(body: MomentumCard(score: MomentumScore(80, 70))),
    );
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.byTooltip('What momentum is'));
    await tester.pumpAndSettle();

    expect(find.text('What momentum is'), findsOneWidget);
    expect(find.text('Habits · 40%'), findsOneWidget);
    expect(find.text('Tasks · 35%'), findsOneWidget);
    expect(find.text('Consistency · 25%'), findsOneWidget);

    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();

    expect(find.text('Habits · 40%'), findsNothing);
  });
}
