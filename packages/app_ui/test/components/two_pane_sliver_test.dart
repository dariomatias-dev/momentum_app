import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const start = Key('start');
  const end = Key('end');

  Future<void> pump(WidgetTester tester, double width, Widget widget) {
    tester.view.physicalSize = Size(width, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    return tester.pumpWidget(MaterialApp(home: widget));
  }

  testWidgets('shares the width and scrolls both panes as one', (tester) async {
    await pump(
      tester,
      1000,
      const CustomScrollView(
        slivers: [
          TwoPaneSliver(
            endFlex: 3,
            start: SliverToBoxAdapter(child: SizedBox(key: start, height: 900)),
            end: SliverToBoxAdapter(child: SizedBox(key: end, height: 1200)),
          ),
        ],
      ),
    );

    expect(
      tester.getRect(find.byKey(start)),
      const Rect.fromLTRB(AppSpacing.md, 0, 250 - AppSpacing.sm, 900),
    );
    expect(
      tester.getRect(find.byKey(end)),
      const Rect.fromLTRB(250 + AppSpacing.sm, 0, 1000 - AppSpacing.md, 1200),
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -200));
    await tester.pump();
    expect(
      tester.getTopLeft(find.byKey(start)).dy,
      tester.getTopLeft(find.byKey(end)).dy,
    );
    expect(tester.getTopLeft(find.byKey(start)).dy, lessThan(0));
  });

  testWidgets('fits from the width of an open foldable', (tester) async {
    for (final (width, fits) in [
      (AppBreakpoints.twoColumns - 1, false),
      (AppBreakpoints.twoColumns, true),
    ]) {
      late bool result;
      await pump(
        tester,
        width,
        Builder(
          builder: (context) {
            result = TwoPaneSliver.fits(context);
            return const SizedBox.shrink();
          },
        ),
      );
      expect(result, fits);
    }
  });
}
