import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/navigation/app_router.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/splash/presentation/widgets/splash_overlay.dart';

/// Root widget of Momentum: theme, language and the settings that reach the
/// whole tree.
class MomentumApp extends ConsumerWidget {
  /// Creates the root widget.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final accent = settings.useDynamicColor
        ? ref.watch(systemAccentProvider)
        : null;
    ThemeData theme(Brightness brightness) => AppTheme.build(
      accent == null
          ? AppTheme.scheme(
              settings.seed.color,
              brightness,
              settings.paletteStyle.variant,
            )
          : AppTheme.scheme(accent, brightness),
    );

    return MaterialApp.router(
      routerConfig: ref.watch(appRouterProvider),
      onGenerateTitle: (context) => context.l10n.appTitle,
      scaffoldMessengerKey: AppToast.messengerKey,
      // The generated list carries the delegates of the Material library of
      // the SDK, which don't translate the widgets of material_ui.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: resolveAppLocale,
      debugShowCheckedModeBanner: false,
      themeMode: settings.themeMode.themeMode,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      // AppAnimatedTheme below animates the change instead.
      themeAnimationDuration: Duration.zero,
      builder: (context, child) => AppAnimatedTheme(
        data: Theme.of(context),
        child: HapticScope(
          enabled: settings.haptics,
          child: MotionScope(
            reduceMotion: settings.reduceMotion,
            child: KeyboardFocusGuard(child: SplashOverlay(child: child!)),
          ),
        ),
      ),
    );
  }
}
