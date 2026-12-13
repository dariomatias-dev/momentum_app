import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/momentum_card.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  Future<void> pump(WidgetTester tester, MomentumScore score) async {
    await pumpApp(tester, Scaffold(body: MomentumCard(score: score)));
    await tester.pump(const Duration(seconds: 1));
  }

  StatusPill pill(WidgetTester tester) =>
      tester.widget<StatusPill>(find.byType(StatusPill));

  testWidgets('shows the score, its share of the bar and the gain', (
    tester,
  ) async {
    await pump(tester, const MomentumScore(72, 60));

    expect(find.text('Momentum of the week'), findsOneWidget);
    expect(find.text('/100'), findsOneWidget);
    expect(
      tester.widget<AnimatedNumber>(find.byType(AnimatedNumber)).value,
      72,
    );
    expect(
      tester
          .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
          .widthFactor,
      closeTo(0.72, 0.001),
    );
    expect(pill(tester).label, '+12 vs. last week');
    expect(pill(tester).icon, Icons.trending_up_rounded);
  });

  testWidgets('a fall is shown as one', (tester) async {
    await pump(tester, const MomentumScore(40, 55));

    expect(pill(tester).label, '-15 vs. last week');
    expect(pill(tester).icon, Icons.trending_down_rounded);
  });
}
