import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock_provider.g.dart';

/// Reads the current time.
typedef Clock = DateTime Function();

/// The only source of "now", so tests can fix it.
@Riverpod(keepAlive: true)
Clock clock(Ref ref) => DateTime.now;
