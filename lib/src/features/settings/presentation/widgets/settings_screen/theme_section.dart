import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

/// Brightness, accent color and palette style.
class ThemeSection extends ConsumerWidget {
  /// The theme choices.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final intents = ref.read(settingsViewModelProvider.notifier);
    final hasSystemColors = ref.watch(systemAccentProvider) != null;
    final dynamicColors = settings.useDynamicColor && hasSystemColors;
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.settingsThemeTitle),
        ConnectedButtonGroup<ThemePreference>(
          selected: settings.themeMode,
          onChanged: intents.setThemeMode,
          items: [
            for (final mode in ThemePreference.values)
              ButtonGroupItem(
                value: mode,
                label: mode.label(l10n),
                icon: Icon(switch (mode) {
                  ThemePreference.system => Icons.brightness_auto_rounded,
                  ThemePreference.light => Icons.light_mode_rounded,
                  ThemePreference.dark => Icons.dark_mode_rounded,
                }),
              ),
          ],
        ),
        SectionHeader(l10n.settingsAccentTitle),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    for (final seed in SeedPalette.values)
                      _Swatch(
                        seed: seed,
                        selected: !dynamicColors && settings.seed == seed,
                        onTap: () {
                          context.haptic(HapticKind.selection);
                          intents
                            ..setSeed(seed)
                            ..setUseDynamicColor(value: false);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.settingsPaletteStyle,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                ConnectedButtonGroup<PaletteStyle>(
                  height: AppSizes.buttonMinHeight,
                  selected: settings.paletteStyle,
                  onChanged: dynamicColors ? null : intents.setPaletteStyle,
                  items: [
                    for (final style in PaletteStyle.values)
                      ButtonGroupItem(
                        value: style,
                        label: style.label(l10n),
                        tooltip: style.description(l10n),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (hasSystemColors) ...[
          const SizedBox(height: AppSpacing.xxs),
          SegmentedGroup(
            children: [
              SwitchTile(
                icon: Icons.wallpaper_rounded,
                title: l10n.settingsSystemColors,
                subtitle: l10n.settingsSystemColorsHint,
                value: settings.useDynamicColor,
                onChanged: (on) => intents.setUseDynamicColor(value: on),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// One accent color, shown in the brightness of the app.
class _Swatch extends StatelessWidget {
  const new({required this.seed, required this.selected, required this.onTap});

  final SeedPalette seed;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = AppTheme.scheme(seed.color, Theme.of(context).brightness);
    final name = seed.label(context.l10n);

    return SwatchButton(
      color: scheme.primary,
      onColor: scheme.onPrimary,
      label: context.l10n.settingsColorOption(name),
      caption: name,
      selected: selected,
      onTap: onTap,
    );
  }
}
