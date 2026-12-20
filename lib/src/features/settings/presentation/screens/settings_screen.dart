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
  /// The settings screen.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wide = TwoPaneSliver.fits(context);
    const appearance = [ThemeSection(), MotionSection()];
    final data = [
      if (ref.watch(remindersSupportedProvider)) const NotificationsSection(),
      const DataSection(),
    ];

    return Scaffold(
      body: ReadableWidth(
        maxWidth: wide ? AppBreakpoints.page : AppBreakpoints.readable,
        child: CustomScrollView(
          slivers: [
            SliverAppBar.large(title: Text(context.l10n.shellSettings)),
            if (wide) ...[
              TwoPaneSliver(
                start: SliverList.list(children: appearance),
                end: SliverList.list(children: data),
              ),
              const SliverToBoxAdapter(child: SettingsFooter()),
            ] else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                sliver: SliverList.list(
                  children: [...appearance, ...data, const SettingsFooter()],
                ),
              ),
            const BottomClearance(fab: false),
          ],
        ),
      ),
    );
  }
}
