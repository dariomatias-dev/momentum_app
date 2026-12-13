import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  test('reads the version of the installed app', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    PackageInfo.setMockInitialValues(
      appName: 'Momentum',
      packageName: 'app',
      version: '2.3.4',
      buildNumber: '7',
      buildSignature: '',
    );
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(appVersionProvider, (_, _) {});

    expect(await container.read(appVersionProvider.future), '2.3.4');
  });
}
