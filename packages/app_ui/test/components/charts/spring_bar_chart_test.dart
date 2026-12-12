import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(body: Center(child: child)),
  ),
);

List<double> _heights(WidgetTester tester) => [
  for (final element in find.byType(Container).evaluate()) element.size!.height,
];

void main() {
  const labels = ['Mon', 'Tue', 'Wed'];
  const values = [2, 4, 0];

  testWidgets('bars grow in proportion to their value', (tester) async {
    await tester.pumpWidget(
      _app(const SpringBarChart(values: values, labels: labels)),
    );
    expect(_heights(tester), everyElement(0));

    await tester.pumpAndSettle();
    final [mon, tue, wed] = _heights(tester);
    expect(tue, SpringBarChart.defaultHeight - 52);
    expect(mon, closeTo(tue / 2, 1));
    expect(wed, SpringBarChart.maxBarWidth);
  });

  testWidgets('is full at once when motion is reduced', (tester) async {
    await tester.pumpWidget(
      _app(const SpringBarChart(values: values, labels: labels), reduce: true),
    );

    expect(_heights(tester), everyElement(greaterThan(0)));
  });

  testWidgets('a static chart reads as one summary', (tester) async {
    await tester.pumpWidget(
      _app(
        const SpringBarChart(
          values: values,
          labels: labels,
          semanticsLabel: 'Done per day',
        ),
      ),
    );

    expect(
      tester.getSemantics(find.byType(SpringBarChart)),
      matchesSemantics(label: 'Done per day', value: 'Mon: 2, Tue: 4, Wed: 0'),
    );
  });

  testWidgets('a tappable chart has a button per bar', (tester) async {
    int? picked;
    await tester.pumpWidget(
      _app(
        SpringBarChart(
          values: values,
          labels: labels,
          highlight: 1,
          onSelected: (i) => picked = i,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(find.bySemanticsLabel('Tue: 4')),
      matchesSemantics(
        label: 'Tue: 4',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    await tester.tap(find.text('Wed'));
    expect(picked, 2);
  });

  testWidgets('every value needs a label', (tester) async {
    await tester.pumpWidget(
      _app(const SpringBarChart(values: [1], labels: [])),
    );

    expect(tester.takeException(), isAssertionError);
  });
}
