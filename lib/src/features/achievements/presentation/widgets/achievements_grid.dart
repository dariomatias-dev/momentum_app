import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_badge.dart';

/// The badges of every milestone, in the order given.
class AchievementsGrid extends StatelessWidget {
  /// The grid of [achievements].
  const new({required this.achievements, super.key});

  /// The milestones.
  final List<Achievement> achievements;

  static const _wideFrom = 520.0;
  static const _height = 164.0;

  // Room for the two lines of text to grow with the text size.
  static const _heightPerScale = 48.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth >= _wideFrom ? 4 : 3;
      const gap = AppSpacing.sm;
      final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
      final scale = MediaQuery.textScalerOf(context).scale(1);
      final height = _height + _heightPerScale * (scale - 1);

      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final achievement in achievements)
            SizedBox(
              width: width,
              height: height,
              child: AchievementBadge(achievement: achievement),
            ),
        ],
      );
    },
  );
}
