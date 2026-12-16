import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';

import '../../helpers/app_data_overrides.dart';
import '../../helpers/fake_notification_service.dart';
import '../../helpers/fixed_clock.dart';
import '../../helpers/use_window.dart';

void main() {
  late FakeNotificationService notifications;

  Future<void> frames(WidgetTester tester) async {
    for (var frame = 0; frame < 20; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<ProviderContainer> start(
    WidgetTester tester, {
    NotificationPayload? launchedBy,
  }) async {
    useWindow(tester);
    notifications = FakeNotificationService()..launchedBy = launchedBy;
    final container = ProviderContainer(
      overrides: [
        ...appDataOverrides(
          habits: [Habit(id: 'h', name: 'Water', createdAt: testNow)],
        ),
        notificationServiceProvider.overrideWithValue(notifications),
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
    return container;
  }

  testWidgets('the app started by a habit reminder shows the habit', (
    tester,
  ) async {
    await start(tester, launchedBy: const NotificationPayload.habit('h'));

    expect(find.byType(HabitDetailScreen), findsOneWidget);
  });

  testWidgets('a tap while open goes to what it is about', (tester) async {
    final container = await start(tester);
    expect(find.byType(HabitDetailScreen), findsNothing);

    notifications.tap(const NotificationPayload.habit('h'));
    await frames(tester);
    expect(find.byType(HabitDetailScreen), findsOneWidget);

    notifications.tap(const NotificationPayload.task('t'));
    await frames(tester);
    expect(find.byType(HabitDetailScreen), findsNothing);
    expect(container.read(homeTabProvider), HomeDestination.tasks);

    notifications.tap(const NotificationPayload.summary());
    await frames(tester);
    expect(container.read(homeTabProvider), HomeDestination.stats);
  });

  testWidgets('a reminder of a habit that is gone stays home', (tester) async {
    await start(tester);

    notifications.tap(const NotificationPayload.habit('gone'));
    await frames(tester);

    expect(find.byType(HabitDetailScreen), findsNothing);
  });
}
