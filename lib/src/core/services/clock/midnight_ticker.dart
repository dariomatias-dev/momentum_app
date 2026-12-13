import 'dart:async';

import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'midnight_ticker.g.dart';

/// The current day, changing at midnight while something shows it.
@riverpod
DateTime currentDay(Ref ref) {
  final now = ref.watch(clockProvider)();
  final today = Dates.dayOf(now);
  final timer = Timer(
    Dates.addDays(today, 1).difference(now),
    ref.invalidateSelf,
  );
  ref.onDispose(timer.cancel);
  return today;
}
