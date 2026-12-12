import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'parity_comparator.dart';

/// Seed of the themes components render with in goldens.
const goldenSeed = Color(0xFF6750A4);

/// Pumps [child] centered on a [size] surface under the app theme for
/// [brightness], for golden tests.
///
/// The device pixel ratio is pinned to 1 and the comparator tolerates a few
/// anti-aliased pixels, so images recorded on one machine pass on CI.
Future<void> pumpGolden(
  WidgetTester tester,
  Widget child, {
  required Brightness brightness,
  Size size = const Size(360, 240),
}) async {
  final current = goldenFileComparator;
  if (current is LocalFileComparator && current is! ParityComparator) {
    goldenFileComparator = ParityComparator(
      current.basedir.resolve('golden_test.dart'),
    );
    addTearDown(() => goldenFileComparator = current);
  }
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(AppTheme.scheme(goldenSeed, brightness)),
      home: Scaffold(body: Center(child: child)),
    ),
  );
  // A fixed step instead of pumpAndSettle, since some widgets animate
  // endlessly.
  await tester.pump(const Duration(milliseconds: 300));
}
