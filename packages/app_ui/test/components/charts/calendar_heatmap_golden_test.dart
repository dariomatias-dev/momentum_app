@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/golden_image.dart';
import '../../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('calendar heatmap, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        MotionScope(
          reduceMotion: true,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: CalendarHeatmap(
              end: DateTime(2026, 12, 9),
              weeks: 14,
              intensity: (day) => (day.day % 5) / 4,
              isMarked: (day) => day.day % 7 == 3,
              isOutlined: (day) => day.weekday == DateTime.sunday,
              isDisabled: (day) => day.weekday == DateTime.saturday,
              weekdayLabels: const [
                'Mon',
                'Tue',
                'Wed',
                'Thu',
                'Fri',
                'Sat',
                'Sun',
              ],
              monthLabel: (month) =>
                  const ['Sep', 'Oct', 'Nov', 'Dec'][month - 9],
              lessLabel: 'Less',
              moreLabel: 'More',
            ),
          ),
        ),
        brightness: brightness,
        size: const Size(390, 260),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/calendar_heatmap_${brightness.name}.png'),
      );
    });
  }
}
