import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/settings_footer.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('names the version and where the data is', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(body: SettingsFooter()),
      overrides: [appVersionProvider.overrideWith((ref) async => '1.0.0')],
    );
    await tester.pumpAndSettle();

    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.text('Momentum 1.0.0'), findsOneWidget);
    expect(find.text('Data saved only on this device'), findsOneWidget);
  });
}
