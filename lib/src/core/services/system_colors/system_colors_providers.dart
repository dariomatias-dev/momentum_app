import 'dart:ui';

import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/system_colors/dynamic_system_colors.dart';
import 'package:momentum/src/core/services/system_colors/system_colors.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'system_colors_providers.g.dart';

/// The colors of the platform.
@Riverpod(keepAlive: true)
SystemColors systemColors(Ref ref) => const DynamicSystemColors();

/// The accent of the system, read once before the first frame so the colors
/// don't change in front of the user.
@Riverpod(keepAlive: true)
class SystemAccent extends _$SystemAccent {
  /// How long the app waits for the platform before starting without it.
  static const timeout = Duration(milliseconds: 300);

  @override
  Color? build() => null;

  /// Reads the accent; it stays null when the platform fails or is slow.
  Future<void> load() async {
    try {
      state = await ref
          .read(systemColorsProvider)
          .accent()
          .timeout(timeout, onTimeout: () => null);
    } on Object catch (error, stackTrace) {
      ref
          .read(errorReporterProvider)
          .report(error, stackTrace, context: 'Reading the system accent');
    }
  }
}
