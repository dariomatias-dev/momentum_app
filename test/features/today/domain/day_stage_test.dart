import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/today/domain/day_stage.dart';

DayStage _at(double ratio) => DayStage.of(Progress((ratio * 100).round(), 100));

void main() {
  test('each stage starts at its threshold', () {
    expect(_at(0), DayStage.notStarted);
    expect(_at(0.01), DayStage.started);
    expect(_at(0.32), DayStage.started);
    expect(_at(0.33), DayStage.steady);
    expect(_at(0.34), DayStage.steady);
    expect(_at(0.65), DayStage.steady);
    expect(_at(0.66), DayStage.closing);
    expect(_at(0.67), DayStage.closing);
    expect(_at(0.99), DayStage.closing);
  });

  test('a finished day and an empty one have their own', () {
    expect(DayStage.of(const Progress(2, 2)), DayStage.complete);
    expect(DayStage.of(const Progress(0, 0)), DayStage.nothingPlanned);
  });
}
