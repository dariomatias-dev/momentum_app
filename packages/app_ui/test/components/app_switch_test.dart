import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _Harness extends StatefulWidget {
  const new({this.enabled = true, this.tile = false});

  final bool enabled;
  final bool tile;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  bool _value = false;

  void _set(bool value) => setState(() => _value = value);

  @override
  Widget build(BuildContext context) {
    final onChanged = widget.enabled ? _set : null;
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: widget.tile
              ? SwitchTile(
                  title: 'Reminders',
                  subtitle: 'Daily at 08:00',
                  icon: Icons.alarm,
                  value: _value,
                  onChanged: onChanged,
                )
              : AppSwitch(value: _value, onChanged: onChanged),
        ),
      ),
    );
  }
}

bool _on(WidgetTester tester) =>
    tester.widget<AppSwitch>(find.byType(AppSwitch)).value;

AnimatedShape _thumb(WidgetTester tester) =>
    tester.widget<AnimatedShape>(find.byType(AnimatedShape));

void main() {
  group('AppSwitch', () {
    testWidgets('toggles and morphs the thumb', (tester) async {
      await tester.pumpWidget(const _Harness());

      expect(_thumb(tester).shape, MShape.circle);
      expect(_thumb(tester).size, AppSwitch.thumbOff);
      expect(tester.getSize(find.byType(AppSwitch)), const Size(56, 48));

      await tester.tap(find.byType(AppSwitch));
      await tester.pumpAndSettle();

      expect(_on(tester), isTrue);
      expect(_thumb(tester).shape, MShape.cookie9);
      expect(_thumb(tester).size, AppSwitch.thumbOn);
      expect(
        tester.getSemantics(find.byType(AppSwitch)),
        matchesSemantics(
          hasToggledState: true,
          isToggled: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
    });

    testWidgets('grows the thumb while pressed', (tester) async {
      await tester.pumpWidget(const _Harness());

      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(AppSwitch)),
      );
      await tester.pump();
      expect(_thumb(tester).size, AppSwitch.thumbPressed);

      await gesture.moveBy(const Offset(0, 300));
      await gesture.cancel();
      await tester.pump();
      expect(_thumb(tester).size, AppSwitch.thumbOff);
      expect(_on(tester), isFalse);
    });

    testWidgets('is dimmed and inert when disabled', (tester) async {
      await tester.pumpWidget(const _Harness(enabled: false));

      await tester.tap(find.byType(AppSwitch));
      await tester.pumpAndSettle();

      expect(_on(tester), isFalse);
      expect(
        tester
            .widget<Opacity>(
              find.descendant(
                of: find.byType(AppSwitch),
                matching: find.byType(Opacity),
              ),
            )
            .opacity,
        AppSwitch.disabledOpacity,
      );
    });
  });

  group('SwitchTile', () {
    testWidgets('the whole row toggles', (tester) async {
      await tester.pumpWidget(const _Harness(tile: true));

      await tester.tap(find.text('Reminders'));
      await tester.pumpAndSettle();
      expect(_on(tester), isTrue);

      await tester.tap(find.byType(AppSwitch));
      await tester.pumpAndSettle();
      expect(_on(tester), isFalse);
      expect(find.text('Daily at 08:00'), findsOneWidget);
      expect(find.byIcon(Icons.alarm), findsOneWidget);
    });

    testWidgets('a disabled row ignores taps', (tester) async {
      await tester.pumpWidget(const _Harness(enabled: false, tile: true));

      await tester.tap(find.text('Reminders'));
      await tester.pumpAndSettle();

      expect(_on(tester), isFalse);
    });

    testWidgets('works without subtitle or icon', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SwitchTile(title: 'Plain', value: true, onChanged: (_) {}),
          ),
        ),
      );

      expect(find.byType(Icon), findsOneWidget);
    });
  });
}
