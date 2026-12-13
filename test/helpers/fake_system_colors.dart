import 'dart:ui';

import 'package:momentum/src/core/services/system_colors/system_colors.dart';

/// [SystemColors] answering what a test says.
class FakeSystemColors implements SystemColors {
  /// Answers with [read], or with no accent.
  new([this.read]);

  /// What [accent] does.
  final Future<Color?> Function()? read;

  @override
  Future<Color?> accent() async => await read?.call();
}
