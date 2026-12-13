import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/motion_section.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('switches the animations and the haptics', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(body: MotionSection()),
      overrides: appDataOverrides(),
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(MotionSection)),
    );

    await tester.tap(find.text('Reduce motion'));
    await tester.tap(find.text('Haptic feedback'));
    await tester.pumpAndSettle();

    final settings = container.read(settingsViewModelProvider);
    expect(settings.reduceMotion, isTrue);
    expect(settings.haptics, isFalse);
  });

  testWidgets('changing the haptics leaves the theme alone', (tester) async {
    final container = ProviderContainer(overrides: appDataOverrides());
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    ThemeData theme() => Theme.of(tester.element(find.byType(HomeShell)));
    final before = theme();

    container.read(settingsViewModelProvider.notifier).setHaptics(value: false);
    await tester.pump();

    expect(theme(), before);
  });
}
