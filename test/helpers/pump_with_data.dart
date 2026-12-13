import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';

import 'pump_app.dart';

/// Pumps [widget] with [overrides] once the data is loaded, and gives the
/// container. Fixed frames, because some widgets never stop animating.
Future<ProviderContainer> pumpWithData(
  WidgetTester tester,
  Widget widget, {
  required List<Override> overrides,
}) async {
  await pumpApp(tester, widget, overrides: overrides);
  final container = ProviderScope.containerOf(
    tester.element(find.byWidget(widget)),
  );
  await container.read(appDataProvider.future);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  return container;
}
