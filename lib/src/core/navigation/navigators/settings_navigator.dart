import 'package:flutter/widgets.dart';
import 'package:momentum/src/core/navigation/app_router.dart';

/// Navigation to the settings.
abstract final class SettingsNavigator {
  /// Shows the settings over the current screen.
  static Future<void> openSettings(BuildContext context) =>
      const SettingsRoute().push<void>(context);
}
