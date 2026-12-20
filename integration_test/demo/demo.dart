/// What the scripted videos share: the app with the example data, unhurried
/// moves and the lines `scripts/media/record.sh` waits for.
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';

import '../helpers/app_harness.dart';

/// Lets every frame reach the screen, as a recording needs.
void useLiveFrames() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized().framePolicy =
      LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
}

/// Launches the app with the example data, past its celebrations.
Future<ProviderContainer> launchDemo(WidgetTester tester) async {
  final container = await launchApp(
    tester,
    clock: () => DateTime(2026, 12, 8, 10),
  );
  container.read(sampleLoaderProvider)(
    sampleTexts(lookupAppLocalizations(const Locale('pt'))),
  );
  for (var second = 0; second < 8; second++) {
    await tester.pump(const Duration(seconds: 1));
  }
  return container;
}

int _pointer = 1000;

/// Moves at the pace of someone showing the app.
extension DemoActions on WidgetTester {
  /// Holds the scene for [time] of the clock on the wall: each frame of an
  /// emulator takes long enough to stretch a count of them.
  Future<void> pause([
    Duration time = const Duration(milliseconds: 1100),
  ]) async {
    final watch = Stopwatch()..start();
    while (watch.elapsed < time) {
      await pump(const Duration(milliseconds: 16));
    }
  }

  /// Scrolls [finder] into view, if it is out of it, and taps it.
  Future<void> show(Finder finder) async {
    // A screen that already shows it stays still.
    if (finder.hitTestable().evaluate().isEmpty) {
      await Scrollable.ensureVisible(
        element(finder),
        alignment: 0.5,
        duration: const Duration(milliseconds: 500),
      );
      await pause(const Duration(milliseconds: 600));
    }
    await touch(finder);
  }

  /// Taps [finder] as a finger would: a test pointer is drawn on the screen.
  Future<void> touch(Finder finder) async {
    final binding = IntegrationTestWidgetsFlutterBinding.instance
      // Restored below: a test may not leave it changed.
      ..shouldPropagateDevicePointerEvents = true;
    final position = getCenter(finder);
    final pointer = _pointer++;
    final mark = _show(_TouchMark(from: position, to: position));
    await pause(const Duration(milliseconds: 250));
    binding.handlePointerEvent(
      PointerDownEvent(pointer: pointer, position: position),
    );
    await pause(const Duration(milliseconds: 100));
    binding
      ..handlePointerEvent(PointerUpEvent(pointer: pointer, position: position))
      ..shouldPropagateDevicePointerEvents = false;
    await pause();
    _hide(mark);
  }

  /// Writes [text] into [field] one letter at a time.
  Future<void> type(Finder field, String text) async {
    for (var length = 1; length <= text.length; length++) {
      await enterText(field, text.substring(0, length));
      await pause(const Duration(milliseconds: 80));
    }
    await pause(const Duration(milliseconds: 600));
  }

  /// Opens the tab named [label], from the bar or from the rail.
  Future<void> goTo(String label) {
    final bar = find.byType(AppNavigationBar);
    final menu = bar.evaluate().isEmpty ? find.byType(NavigationRail) : bar;
    return touch(find.descendant(of: menu, matching: find.text(label)));
  }

  /// Scrolls the screen down [by], without the mark a test pointer leaves.
  Future<void> scroll(double by) async {
    const time = Duration(milliseconds: 1300);
    final position = stateList<ScrollableState>(
      find.byType(Scrollable).hitTestable(),
    ).map((state) => state.position).firstWhere((p) => p.axis == Axis.vertical);
    final size = view.physicalSize / view.devicePixelRatio;
    final finger = Offset(size.width * 0.75, size.height * 0.65);
    final mark = _show(
      _TouchMark(from: finger, to: finger.translate(0, -size.height * 0.3)),
    );
    unawaited(
      position.animateTo(
        position.pixels + by,
        duration: time,
        curve: Curves.easeInOutCubic,
      ),
    );
    await pause(time);
    _hide(mark);
  }

  /// Says on the screen what happens to the device, which no touch shows.
  Future<void> caption(String text, {required String cue}) async {
    final entry = _show(_Caption(text));
    await pause(const Duration(seconds: 1));
    await this.cue(cue);
    _hide(entry);
  }

  OverlayEntry _show(Widget child) {
    final entry = OverlayEntry(builder: (_) => IgnorePointer(child: child));
    stateList<OverlayState>(find.byType(Overlay)).first.insert(entry);
    return entry;
  }

  void _hide(OverlayEntry entry) => entry
    ..remove()
    ..dispose();

  /// Tells the recording script to do [what], and gives it time to.
  Future<void> cue(String what) async {
    debugPrint('CUE $what');
    await pause(const Duration(seconds: 2));
  }
}

/// A finger going from [from] to [to]: it lands, presses and lifts, never
/// standing still, which in a video looks like a frozen frame.
class _TouchMark extends StatelessWidget {
  const new({required this.from, required this.to});

  static const _size = 40.0;

  final Offset from;
  final Offset to;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    final drag = from != to;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: drag ? 1300 : 700),
      builder: (context, t, _) {
        final at = Offset.lerp(from, to, Curves.easeInOutCubic.transform(t))!;
        final land = Curves.easeOutCubic.transform((t / 0.3).clamp(0, 1));
        final lift = Curves.easeOutCubic.transform(
          ((t - (drag ? 0.8 : 0.5)) / (drag ? 0.2 : 0.5)).clamp(0, 1),
        );
        final scale = drag
            ? 1.0
            : 1.4 - 0.4 * land - 0.15 * _press(t) + 0.6 * lift;
        return Stack(
          children: [
            Positioned(
              left: at.dx - _size / 2,
              top: at.dy - _size / 2,
              child: Opacity(
                opacity: land * (1 - lift),
                child: Transform.scale(
                  scale: scale,
                  child: Container(
                    width: _size,
                    height: _size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color.withValues(alpha: 0.24),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // The dip of the finger on the glass, between landing and lifting.
  static double _press(double t) => (1 - (t - 0.45).abs() / 0.15).clamp(0, 1);
}

/// A short line over the screen, above the bottom bar.
class _Caption extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: const Alignment(0, 0.7),
      child: Material(
        color: theme.colorScheme.inverseSurface,
        shape: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Text(
            text,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onInverseSurface,
            ),
          ),
        ),
      ),
    );
  }
}
