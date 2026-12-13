import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';

void main() {
  final today = DateTime(2026, 11, 30); // A Monday.

  test('dayOf drops the time', () {
    expect(Dates.dayOf(DateTime(2026, 11, 30, 23, 59)), today);
  });

  test('addDays crosses months, years and leap days', () {
    expect(Dates.addDays(DateTime(2026, 12, 31, 8), 1), DateTime(2027));
    expect(Dates.addDays(DateTime(2028, 2, 28), 1), DateTime(2028, 2, 29));
    expect(Dates.addDays(DateTime(2026, 3), -1), DateTime(2026, 2, 28));
  });

  test('sameDay ignores the time', () {
    expect(Dates.sameDay(DateTime(2026, 11, 30, 1), today), isTrue);
    expect(Dates.sameDay(DateTime(2025, 11, 30), today), isFalse);
  });

  test('daysBetween ignores DST and time of day', () {
    expect(
      Dates.daysBetween(DateTime(2026, 3, 1, 23), DateTime(2026, 3, 2, 1)),
      1,
    );
    expect(Dates.daysBetween(today, Dates.addDays(today, -10)), -10);
  });

  test('startOfWeek is the Monday of the week', () {
    expect(Dates.startOfWeek(today), today);
    expect(Dates.startOfWeek(DateTime(2026, 12, 6, 22)), today);
  });

  test('key pads each part', () {
    expect(Dates.key(DateTime(2026, 3, 7, 15)), '2026-03-07');
  });

  test('key round-trips', () {
    expect(Dates.parseKey(Dates.key(today)), today);
  });

  // Run with TZ=America/Sao_Paulo, the range covers days without a midnight.
  test('random dates keep their arithmetic consistent', () {
    final random = Random(2026);
    for (var i = 0; i < 1000; i++) {
      final date = Dates.addDays(DateTime(2015), random.nextInt(6000));
      final offset = random.nextInt(800) - 400;
      final other = Dates.addDays(date, offset);

      expect(Dates.daysBetween(date, other), offset, reason: '$date $offset');
      expect(Dates.parseKey(Dates.key(other)), other);
      expect(Dates.addDays(other, -offset), date);
      expect(Dates.startOfWeek(other).weekday, DateTime.monday);
    }
  });
}
