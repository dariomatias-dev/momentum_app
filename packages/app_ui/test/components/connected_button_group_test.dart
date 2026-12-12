import 'package:app_ui/app_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const List<ButtonGroupItem<int>> _items = [
  ButtonGroupItem(value: 0, label: 'Day'),
  ButtonGroupItem(value: 1, label: 'Week'),
  ButtonGroupItem(
    value: 2,
    label: '',
    icon: Icon(Icons.calendar_month),
    tooltip: 'Month',
  ),
];

class _Harness extends StatefulWidget {
  const new({this.enabled = true, this.items = _items});

  final bool enabled;
  final List<ButtonGroupItem<int>> items;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  int _selected = 0;
  int changes = 0;

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: 304,
          child: ConnectedButtonGroup<int>(
            items: widget.items,
            selected: _selected,
            onChanged: widget.enabled
                ? (value) => setState(() {
                    _selected = value;
                    changes++;
                  })
                : null,
          ),
        ),
      ),
    ),
  );
}

Finder _segment(int index) => find.byType(AnimatedContainer).at(index);

BorderRadius _radius(WidgetTester tester, int index) =>
    (tester.widget<AnimatedContainer>(_segment(index)).decoration!
                as BoxDecoration)
            .borderRadius!
        as BorderRadius;

double _width(WidgetTester tester, int index) =>
    tester.getSize(_segment(index)).width;

int _changes(WidgetTester tester) =>
    tester.state<_HarnessState>(find.byType(_Harness)).changes;

void main() {
  testWidgets('choosing a segment rounds it fully', (tester) async {
    await tester.pumpWidget(const _Harness());

    expect(
      _radius(tester, 0).topRight.x,
      ConnectedButtonGroup.defaultHeight / 2,
    );
    expect(_radius(tester, 1).topLeft.x, AppRadius.inner);

    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();

    expect(
      _radius(tester, 1).topLeft.x,
      ConnectedButtonGroup.defaultHeight / 2,
    );
    expect(_radius(tester, 0).topRight.x, AppRadius.inner);
    expect(_changes(tester), 1);
  });

  testWidgets('tapping the chosen segment changes nothing', (tester) async {
    await tester.pumpWidget(const _Harness());

    await tester.tap(find.text('Day'));
    await tester.pumpAndSettle();

    expect(_changes(tester), 0);
  });

  testWidgets('the pressed segment widens and its neighbours yield', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness());
    expect(_width(tester, 0), 100);

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Week')),
    );
    await tester.pump(kPressTimeout);
    await tester.pumpAndSettle();
    expect(_width(tester, 1), closeTo(114, 0.01));
    expect(_width(tester, 0), closeTo(93, 0.01));
    expect(_radius(tester, 1).topLeft.x, AppRadius.small);

    await gesture.moveBy(const Offset(0, 300));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_width(tester, 1), 100);
  });

  testWidgets('announces each choice as a radio button', (tester) async {
    await tester.pumpWidget(const _Harness());

    expect(
      tester.getSemantics(find.bySemanticsLabel('Month')),
      matchesSemantics(
        label: 'Month',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );
  });

  testWidgets('a disabled group is dimmed and inert', (tester) async {
    await tester.pumpWidget(const _Harness(enabled: false));

    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();

    expect(_changes(tester), 0);
    expect(
      tester
          .widget<Opacity>(
            find.descendant(
              of: find.byType(ConnectedButtonGroup<int>),
              matching: find.byType(Opacity),
            ),
          )
          .opacity,
      ConnectedButtonGroup.disabledOpacity,
    );
  });

  testWidgets('a single segment keeps its width while pressed', (tester) async {
    await tester.pumpWidget(
      const _Harness(items: [ButtonGroupItem(value: 0, label: 'Only')]),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Only')),
    );
    await tester.pump(kPressTimeout);
    await tester.pumpAndSettle();

    expect(_width(tester, 0), 304);
    await gesture.up();
  });
}
