import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';

import 'parity_comparator.dart';

/// The phone surface goldens render on unless a test asks for another.
const goldenPhoneSize = Size(390, 844);

/// Pumps [screen] inside a themed app at a fixed surface size, for golden
/// tests.
///
/// The device pixel ratio is pinned to 1 so images match across machines.
Future<void> pumpGolden(
  WidgetTester tester,
  Widget screen, {
  required ThemeData theme,
  Size surfaceSize = goldenPhoneSize,
  List<Override> overrides = const [],
}) async {
  final current = goldenFileComparator;
  if (current is LocalFileComparator && current is! ParityComparator) {
    // Tolerates the few anti-aliased pixels that differ between machines.
    goldenFileComparator = ParityComparator(
      current.basedir.resolve('golden_test.dart'),
    );
    addTearDown(() => goldenFileComparator = current);
  }

  tester.view.physicalSize = surfaceSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: theme,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    ),
  );
  // Lets provider chains settle, then advances a fixed duration instead of
  // pumpAndSettle, since some widgets animate continuously.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}
