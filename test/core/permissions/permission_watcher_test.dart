import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/permissions/permission_watcher.dart';

void main() {
  testWidgets('tells each time the app comes back to the front', (
    tester,
  ) async {
    var resumed = 0;
    await tester.pumpWidget(
      PermissionWatcher(onResume: () => resumed++, child: const SizedBox()),
    );
    expect(resumed, 0);

    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    expect(resumed, 1);

    await tester.pumpWidget(const SizedBox());
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(resumed, 1);
  });
}
