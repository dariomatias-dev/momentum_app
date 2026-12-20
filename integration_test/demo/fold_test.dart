import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';

import 'demo.dart';
import 'tour.dart';

void main() {
  useLiveFrames();

  testWidgets('a tour of the app, unfolding halfway', (tester) async {
    final container = await launchDemo(tester);
    await runTour(
      tester,
      container,
      onTasks: () async {
        await tester.caption('Abrindo o aparelho', cue: 'unfold');
        await tester.pause(const Duration(seconds: 2));
        // The open posture keeps the tab of the closed one.
        expect(container.read(homeTabProvider), HomeDestination.tasks);
      },
      onDone: () async {
        await tester.pause();
        await tester.caption('Fechando o aparelho', cue: 'fold');
      },
    );
  });
}
