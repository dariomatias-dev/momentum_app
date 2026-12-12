import 'package:app_ui/app_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late List<Object?> pulses;

  setUp(() {
    pulses = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'HapticFeedback.vibrate') {
            pulses.add(call.arguments);
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<BuildContext> context(WidgetTester tester, {bool? enabled}) async {
    late BuildContext captured;
    Widget child = Builder(
      builder: (context) {
        captured = context;
        return const SizedBox();
      },
    );
    if (enabled != null) child = HapticScope(enabled: enabled, child: child);
    await tester.pumpWidget(child);
    return captured;
  }

  testWidgets('plays each kind', (tester) async {
    final ctx = await context(tester);

    ctx
      ..haptic()
      ..haptic(HapticKind.selection)
      ..haptic(HapticKind.medium)
      ..haptic(HapticKind.heavy);
    await tester.pump();

    expect(pulses, [
      'HapticFeedbackType.lightImpact',
      'HapticFeedbackType.selectionClick',
      'HapticFeedbackType.mediumImpact',
      'HapticFeedbackType.heavyImpact',
    ]);
  });

  testWidgets('plays when the scope enables it', (tester) async {
    final ctx = await context(tester, enabled: true);

    ctx.haptic();
    await tester.pump();

    expect(pulses, hasLength(1));
  });

  testWidgets('stays silent when the scope disables it', (tester) async {
    final ctx = await context(tester, enabled: false);

    ctx.haptic(HapticKind.heavy);
    await tester.pump();

    expect(pulses, isEmpty);
  });

  test('notifies dependents only when the setting changes', () {
    const on = HapticScope(enabled: true, child: SizedBox());
    const alsoOn = HapticScope(enabled: true, child: SizedBox());
    const off = HapticScope(enabled: false, child: SizedBox());

    expect(on.updateShouldNotify(alsoOn), isFalse);
    expect(on.updateShouldNotify(off), isTrue);
  });
}
