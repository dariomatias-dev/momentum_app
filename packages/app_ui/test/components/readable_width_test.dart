import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const child = Key('child');

  Future<void> pump(WidgetTester tester, double width, Widget widget) {
    tester.view.physicalSize = Size(width, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    return tester.pumpWidget(
      Directionality(textDirection: TextDirection.ltr, child: widget),
    );
  }

  testWidgets('limits and centers its child on a wide window', (tester) async {
    await pump(
      tester,
      1000,
      const ReadableWidth(child: SizedBox.expand(key: child)),
    );

    final rect = tester.getRect(find.byKey(child));
    expect(rect.width, AppBreakpoints.readable);
    expect(rect.center.dx, 500);
  });

  testWidgets('takes the whole of a narrow window', (tester) async {
    await pump(
      tester,
      400,
      const ReadableWidth(child: SizedBox.expand(key: child)),
    );

    expect(tester.getSize(find.byKey(child)).width, 400);
  });
}
