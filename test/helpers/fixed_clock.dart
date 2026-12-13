import 'package:momentum/src/core/services/clock/clock_provider.dart';

/// The instant tests run at: a Tuesday morning.
final testNow = DateTime(2026, 12, 8, 10);

/// A clock stopped at [now], or at [testNow].
Clock fixedClock([DateTime? now]) =>
    () => now ?? testNow;
