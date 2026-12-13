import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/weekday_mask.dart';

void main() {
  test('keeps Monday in the first bit and Sunday in the seventh', () {
    expect(WeekdayMask.encode({DateTime.monday}), 1);
    expect(WeekdayMask.encode({DateTime.sunday}), 64);
    expect(WeekdayMask.encode({1, 2, 3, 4, 5, 6, 7}), 127);
    expect(WeekdayMask.encode({}), 0);
  });

  test('reads back what it wrote', () {
    for (var mask = 0; mask < 128; mask++) {
      expect(WeekdayMask.encode(WeekdayMask.decode(mask)), mask);
    }
  });
}
