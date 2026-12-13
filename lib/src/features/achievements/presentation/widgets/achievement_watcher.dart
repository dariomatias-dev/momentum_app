import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/achievements/domain/achievements.dart';

/// Celebrates the achievements unlocked over [child], once each.
///
/// What was already reached the first time it runs is marked as seen without
/// ceremony, so existing data doesn't set off a burst of celebrations.
class AchievementWatcher extends ConsumerStatefulWidget {
  /// Watches over [child], telling [onUnlocked] about each celebration.
  const new({required this.child, super.key, this.onUnlocked});

  /// The app being used.
  final Widget child;

  /// Announces the achievement being celebrated.
  final void Function(BuildContext context, Achievement achievement)?
  onUnlocked;

  /// How long changes settle before the achievements are looked at.
  static const settle = Duration(milliseconds: 900);

  /// How long the confetti falls.
  static const celebration = Duration(milliseconds: 1200);

  @override
  ConsumerState<AchievementWatcher> createState() => _AchievementWatcherState();
}

class _AchievementWatcherState extends ConsumerState<AchievementWatcher> {
  static const _confetti = 48;

  Timer? _pending;
  Timer? _falling;
  bool _play = false;
  bool _watching = false;

  @override
  void initState() {
    super.initState();
    // Nothing is judged before the data is in: an empty list would make
    // everything read later look new.
    ref.listenManual(appDataProvider, (_, data) {
      if (!data.hasValue || _watching) return;
      _watching = true;
      ref
        ..listenManual(allTasksProvider, (_, _) => _schedule())
        ..listenManual(allHabitsProvider, (_, _) => _schedule());
      final silent = ref.read(currentSettingsProvider).seenAchievements.isEmpty;
      _pending = Timer(Duration.zero, () => _check(silent: silent));
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _pending?.cancel();
    _falling?.cancel();
    super.dispose();
  }

  void _schedule() {
    _pending?.cancel();
    _pending = Timer(AchievementWatcher.settle, _check);
  }

  void _check({bool silent = false}) {
    final fresh = Achievements.fresh(
      Achievements.evaluate(
        ref.read(allTasksProvider),
        ref.read(allHabitsProvider),
        ref.read(clockProvider)(),
      ),
      ref.read(currentSettingsProvider).seenAchievements,
    );
    if (fresh.isEmpty) return;
    ref.read(settingsActionsProvider).markAchievementsSeen([
      for (final item in fresh) item.id,
    ]);
    if (silent) return;

    setState(() => _play = true);
    context.haptic(HapticKind.heavy);
    widget.onUnlocked?.call(context, fresh.last);
    _falling?.cancel();
    _falling = Timer(AchievementWatcher.celebration, () {
      setState(() => _play = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: ShapeConfetti(
              play: _play,
              count: _confetti,
              colors: [
                scheme.primary,
                scheme.tertiary,
                scheme.secondary,
                scheme.tertiaryContainer,
                scheme.primaryContainer,
              ],
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ],
    );
  }
}
