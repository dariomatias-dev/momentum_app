import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(List<String> names, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(
      body: SingleChildScrollView(
        child: SegmentedGroup(
          children: [
            for (final name in names)
              SizedBox(key: ValueKey(name), height: 48, child: Text(name)),
          ],
        ),
      ),
    ),
  ),
);

BorderRadius _radius(WidgetTester tester, String name) =>
    (tester
                    .widget<Material>(
                      find
                          .ancestor(
                            of: find.text(name),
                            matching: find.byType(Material),
                          )
                          .first,
                    )
                    .shape!
                as RoundedRectangleBorder)
            .borderRadius
        as BorderRadius;

double _height(WidgetTester tester) =>
    tester.getSize(find.byType(SegmentedGroup)).height;

const _outer = Radius.circular(AppRadius.largeIncreased);
const _inner = Radius.circular(AppRadius.inner);

void main() {
  test('radiusFor rounds the ends of the group', () {
    expect(SegmentedGroup.radiusFor(0, 1).topLeft, _outer);
    expect(SegmentedGroup.radiusFor(0, 1).bottomLeft, _outer);
    expect(SegmentedGroup.radiusFor(1, 3).topLeft, _inner);
    expect(SegmentedGroup.radiusFor(2, 3).bottomLeft, _outer);
  });

  testWidgets('separates items by a small gap', (tester) async {
    await tester.pumpWidget(_app(['a', 'b']));

    expect(_height(tester), 96 + AppSpacing.xxs);
    expect(_radius(tester, 'a').topLeft, _outer);
    expect(_radius(tester, 'a').bottomLeft, _inner);
    expect(_radius(tester, 'b').bottomLeft, _outer);
  });

  testWidgets('a new item grows in and takes the outer corners', (
    tester,
  ) async {
    await tester.pumpWidget(_app(['a']));
    await tester.pumpWidget(_app(['a', 'b']));
    await tester.pump(const Duration(milliseconds: 30));

    expect(_height(tester), lessThan(96 + AppSpacing.xxs));
    await tester.pumpAndSettle();
    expect(_height(tester), 96 + AppSpacing.xxs);
    expect(_radius(tester, 'a').bottomLeft, _inner);
  });

  testWidgets('a removed item collapses before leaving', (tester) async {
    await tester.pumpWidget(_app(['a', 'b', 'c']));
    await tester.pumpWidget(_app(['a', 'c']));
    await tester.pump(const Duration(milliseconds: 60));

    expect(find.text('b'), findsOneWidget);
    expect(_radius(tester, 'b').topLeft, _inner);

    // Removing it again while it leaves changes nothing.
    await tester.pumpWidget(_app(['a', 'c']));
    await tester.pumpAndSettle();
    expect(find.text('b'), findsNothing);
    expect(_height(tester), 96 + AppSpacing.xxs);
  });

  testWidgets('an item that returns while leaving grows back', (tester) async {
    await tester.pumpWidget(_app(['a', 'b']));
    await tester.pumpWidget(_app(['a']));
    await tester.pump(const Duration(milliseconds: 60));

    await tester.pumpWidget(_app(['a', 'b']));
    await tester.pumpAndSettle();

    expect(find.text('b'), findsOneWidget);
    expect(_height(tester), 96 + AppSpacing.xxs);
  });

  testWidgets('changes at once when motion is reduced', (tester) async {
    await tester.pumpWidget(_app(['a', 'b'], reduce: true));
    await tester.pumpWidget(_app(['a', 'c'], reduce: true));
    await tester.pump();

    expect(find.text('b'), findsNothing);
    expect(find.text('c'), findsOneWidget);
    expect(_height(tester), 96 + AppSpacing.xxs);
  });
}
