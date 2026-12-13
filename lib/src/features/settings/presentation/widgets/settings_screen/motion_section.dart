import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

/// Reduced motion and haptic feedback.
class MotionSection extends ConsumerWidget {
  /// The two switches.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final intents = ref.read(settingsViewModelProvider.notifier);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.settingsMotionTitle),
        SegmentedGroup(
          children: [
            SwitchTile(
              icon: Icons.animation_rounded,
              title: l10n.settingsReduceMotion,
              subtitle: l10n.settingsReduceMotionHint,
              value: settings.reduceMotion,
              onChanged: (on) => intents.setReduceMotion(value: on),
            ),
            SwitchTile(
              icon: Icons.vibration_rounded,
              title: l10n.settingsHaptics,
              subtitle: l10n.settingsHapticsHint,
              value: settings.haptics,
              onChanged: (on) => intents.setHaptics(value: on),
            ),
          ],
        ),
      ],
    );
  }
}
