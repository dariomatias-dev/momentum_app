import 'package:flutter_test/flutter_test.dart';

import 'demo.dart';
import 'tour.dart';

void main() {
  useLiveFrames();

  testWidgets('a tour of the app', (tester) async {
    await runTour(tester, await launchDemo(tester));
  });
}
