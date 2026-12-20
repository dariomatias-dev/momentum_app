import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/data_section.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/motion_section.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/notifications_section.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/settings_footer.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/theme_section.dart';

/// The preferences and the data of the app.
class SettingsScreen extends ConsumerWidget {
  /// The settings page.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: ReadableWidth(
      child: CustomScrollView(
        slivers: [
          SliverAppBar.large(title: Text(context.l10n.shellSettings)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            sliver: SliverList.list(
              children: [
                const ThemeSection(),
                const MotionSection(),
                if (ref.watch(remindersSupportedProvider))
                  const NotificationsSection(),
                const DataSection(),
                const SettingsFooter(),
              ],
            ),
          ),
          const BottomClearance(fab: false),
        ],
      ),
    ),
  );
}
