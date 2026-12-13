import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';

const _toast = Duration(milliseconds: 3500);

/// Names the milestone just reached, over the confetti.
void announceAchievement(BuildContext context, Achievement achievement) {
  final l10n = context.l10n;
  AppToast.show(
    context,
    l10n.achievementToast(achievement.milestone.title(l10n)),
    icon: achievement.milestone.kind.icon,
    tone: ToastTone.success,
    duration: _toast,
  );
}
