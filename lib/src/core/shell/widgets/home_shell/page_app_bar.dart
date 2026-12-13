import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/settings_action.dart';

/// The pinned header of a page: a headline title, with no line under it until
/// content scrolls there.
class PageAppBar extends StatelessWidget {
  /// A header reading [title], under [subtitle] when given.
  const new({
    required this.title,
    super.key,
    this.subtitle,
    this.actions = const [SettingsAction()],
  });

  /// Its headline.
  final String title;

  /// A smaller line above the headline.
  final String? subtitle;

  /// Buttons at the end.
  final List<Widget> actions;

  /// Its height with only a title.
  static const height = 72.0;

  /// Its height with a subtitle.
  static const tallHeight = 84.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final subtitle = this.subtitle;

    return SliverAppBar(
      pinned: true,
      toolbarHeight: subtitle == null ? height : tallHeight,
      titleSpacing: AppSpacing.lg,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: AppElevations.none,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle != null)
            Text(
              subtitle,
              style: text.labelLarge?.copyWith(color: scheme.onSurfaceVariant),
            ),
          Text(title, style: text.headlineMedium),
        ],
      ),
      actions: actions,
    );
  }
}
