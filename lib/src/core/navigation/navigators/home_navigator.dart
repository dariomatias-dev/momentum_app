import 'package:flutter/widgets.dart';
import 'package:momentum/src/core/navigation/app_router.dart';

/// Navigation to the home.
abstract final class HomeNavigator {
  /// Leaves whatever is open and shows the home.
  static void goToHome(BuildContext context) => const HomeRoute().go(context);
}
