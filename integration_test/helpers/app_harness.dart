/// Starts the real app for a flow test, and drives it.
///
/// The database is in memory and the preferences are a fake, so the data of
/// whoever uses the device is left alone.
library;

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/permissions/permission_providers.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';

import '../../test/helpers/fake_key_value_storage.dart';
import '../../test/helpers/fake_notification_permission_service.dart';

/// Launches the app in Portuguese. [clock] stops or moves time; [overrides]
/// stand in for whatever else the flow needs to.
///
/// Only the system prompt for notifications is always stood in: a test can't
/// answer it.
Future<ProviderContainer> launchApp(
  WidgetTester tester, {
  Clock? clock,
  List<Override> overrides = const [],
}) async {
  tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  final container = await bootstrap(
    overrides: [
      appDatabaseProvider.overrideWith((ref) {
        final database = AppDatabase(NativeDatabase.memory());
        ref.onDispose(database.close);
        return database;
      }),
      keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
      notificationPermissionServiceProvider.overrideWithValue(
        FakeNotificationPermissionService(),
      ),
      if (clock != null) clockProvider.overrideWithValue(clock),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const MomentumApp()),
  );
  await tester.settle();
  return container;
}

/// The moves every flow makes.
extension FlowActions on WidgetTester {
  /// Advances a while. Some shapes never stop moving, so there is no settling.
  Future<void> settle() async {
    for (var frame = 0; frame < 20; frame++) {
      await pump(const Duration(milliseconds: 100));
    }
  }

  /// Brings [finder] into view and taps it.
  Future<void> tapOn(Finder finder) async {
    await ensureVisible(finder);
    await settle();
    await tap(finder);
    await settle();
  }

  /// Opens the tab named [label], from the bar of a phone or the rail of a
  /// wide screen.
  Future<void> openTab(String label) {
    final bar = find.byType(AppNavigationBar);
    final menu = bar.evaluate().isEmpty ? find.byType(NavigationRail) : bar;
    return tapOn(find.descendant(of: menu, matching: find.text(label)));
  }

  /// Picks [item] from the create button.
  Future<void> create(String item) async {
    await tapOn(find.byTooltip('Criar'));
    // The last one: an empty day also offers it on the screen itself.
    await tapOn(find.text(item).last);
  }

  /// Scrolls the screen of type [screen] until [finder] is built, then taps.
  Future<void> tapInScreen(Type screen, Finder finder) async {
    await scrollUntilVisible(
      finder,
      200,
      scrollable: find
          .descendant(
            of: find.byType(screen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tapOn(finder);
  }
}
