import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';

/// How far into its plan a day is, which decides what the app says about it.
enum DayStage {
  /// Nothing to do today.
  nothingPlanned,

  /// Nothing done yet.
  notStarted,

  /// Something done, under a third.
  started,

  /// At least a third.
  steady,

  /// At least two thirds.
  closing,

  /// Everything done.
  complete;

  /// The stage of [progress].
  factory of(Progress progress) {
    if (progress.total == 0) return nothingPlanned;
    if (progress.isComplete) return complete;
    final ratio = progress.ratio;
    if (ratio >= _closing) return closing;
    if (ratio >= _steady) return steady;
    return ratio > 0 ? started : notStarted;
  }

  static const _steady = 0.33;
  static const _closing = 0.66;
}
