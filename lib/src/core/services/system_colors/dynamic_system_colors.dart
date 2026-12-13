import 'dart:ui';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:momentum/src/core/services/system_colors/system_colors.dart';

/// [SystemColors] of the wallpaper palette on Android 12 and later, and of
/// the accent color on desktop.
class DynamicSystemColors implements SystemColors {
  /// Reads the colors through the platform plugin.
  const new();

  @override
  Future<Color?> accent() async {
    final palette = await DynamicColorPlugin.getCorePalette();
    if (palette != null) return Color(palette.primary.get(40));
    return await DynamicColorPlugin.getAccentColor();
  }
}
