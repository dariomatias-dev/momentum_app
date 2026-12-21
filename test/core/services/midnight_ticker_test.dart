import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';

void main() {
  testWidgets('the day turns over at midnight while it is watched', (
    tester,
  ) async {
    var now = DateTime(2026, 12, 8, 23, 59, 59);
    final container = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(() => now)],
    );
    addTearDown(container.dispose);
    final days = <DateTime>[];
    final watch = container.listen(
      currentDayProvider,
      (_, day) => days.add(day),
      fireImmediately: true,
    );

    now = DateTime(2026, 12, 9);
    await tester.pump(const Duration(seconds: 1));

    expect(days, [DateTime(2026, 12, 8), DateTime(2026, 12, 9)]);

    // Nobody left to tell: the timer is cancelled, or the test would fail.
    watch.close();
    await tester.pump();
  });

  testWidgets('the hour turns over on the hour while it is watched', (
    tester,
  ) async {
    var now = DateTime(2026, 12, 8, 11, 59, 59);
    final container = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(() => now)],
    );
    addTearDown(container.dispose);
    final hours = <DateTime>[];
    final watch = container.listen(
      currentHourProvider,
      (_, hour) => hours.add(hour),
      fireImmediately: true,
    );

    now = DateTime(2026, 12, 8, 12);
    await tester.pump(const Duration(seconds: 1));

    expect(hours, [DateTime(2026, 12, 8, 11), DateTime(2026, 12, 8, 12)]);

    watch.close();
    await tester.pump();
  });
}
