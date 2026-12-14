import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/app_info/app_info_providers.dart';

/// The mark of the app, its version and where the data is kept.
class SettingsFooter extends ConsumerWidget {
  /// The end of the settings.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final version = ref.watch(appVersionProvider).value;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xxl),
      child: Column(
        children: [
          AppLogo(semanticsLabel: l10n.appTitle),
          const SizedBox(height: AppSpacing.smMd),
          // Kept while the version is read, so nothing moves when it arrives.
          Text(
            version == null ? '' : l10n.settingsVersion(version),
            style: text.titleSmall,
          ),
          Text(
            l10n.settingsDataLocal,
            textAlign: TextAlign.center,
            style: text.bodySmall!.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
