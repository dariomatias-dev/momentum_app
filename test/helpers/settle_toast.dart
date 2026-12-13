import 'package:flutter_test/flutter_test.dart';

/// Lets a toast go away, so its timer doesn't outlive the test.
Future<void> settleToast(WidgetTester tester) async {
  for (var second = 0; second < 6; second++) {
    await tester.pump(const Duration(seconds: 1));
  }
}
