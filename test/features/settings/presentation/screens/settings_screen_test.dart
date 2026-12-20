import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/core/services/device_file/device_file_providers.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/notifications_section.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/theme_section.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fake_device_file_service.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/settle_toast.dart';
import '../../../../helpers/use_window.dart';

void main() {
  Future<void> frames(WidgetTester tester) async {
    for (var frame = 0; frame < 20; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('a backup is exported and another restored from the app', (
    tester,
  ) async {
    useWindow(tester);
    final files = FakeDeviceFileService();
    final container = ProviderContainer(
      overrides: [
        ...appDataOverrides(
          tasks: [Task(id: 't', title: 'Original', createdAt: testNow)],
        ),
        deviceFileServiceProvider.overrideWithValue(files),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
      ],
    );
    addTearDown(container.dispose);
    await container.read(appDataProvider.future);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await frames(tester);

    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await frames(tester);
    }

    Future<void> row(String title) async {
      await tester.scrollUntilVisible(
        find.text(title),
        300,
        scrollable: find
            .descendant(
              of: find.byType(SettingsScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await frames(tester);
      await tap(find.text(title));
    }

    List<String> titles() => [
      for (final task in container.read(allTasksProvider)) task.title,
    ];

    await tap(find.byTooltip('Settings'));
    await row('Export backup');
    final saved = utf8.decode(files.savedBytes!);
    expect(saved, contains('Original'));
    await settleToast(tester);

    files.fileToPick = utf8.encode(saved.replaceAll('Original', 'Restored'));
    await row('Import backup');
    await tap(find.text('Restore'));
    expect(titles(), ['Restored']);
    await settleToast(tester);

    files.fileToPick = utf8.encode('{"app": "other"}');
    await row('Import backup');
    expect(find.text('Restore backup?'), findsNothing);
    expect(titles(), ['Restored']);
    await settleToast(tester);
  });

  testWidgets('offers no reminders where none can ring', (tester) async {
    useWindow(tester, const Size(412, 1800));
    await pumpWithData(
      tester,
      const SettingsScreen(),
      overrides: [
        ...appDataOverrides(),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
        remindersSupportedProvider.overrideWithValue(false),
      ],
    );

    expect(find.byType(NotificationsSection), findsNothing);
  });

  testWidgets('a wide window puts the data beside the appearance', (
    tester,
  ) async {
    useWindow(tester, const Size(1200, 900));
    await pumpWithData(
      tester,
      const SettingsScreen(),
      overrides: [
        ...appDataOverrides(),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
        remindersSupportedProvider.overrideWithValue(true),
      ],
    );

    final theme = tester.getRect(find.byType(ThemeSection));
    final reminders = tester.getRect(find.byType(NotificationsSection));
    expect(reminders.left, greaterThan(theme.right));
    expect(reminders.top, theme.top);
  });
}
