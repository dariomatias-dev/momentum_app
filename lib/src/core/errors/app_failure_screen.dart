import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';

/// What shows when the app cannot start. It stands on its own, with the
/// default colors, because nothing else can be relied on by then.
class AppFailureScreen extends StatelessWidget {
  /// Offers to try again through [onRetry].
  const new({required this.onRetry, super.key});

  /// Starts the app over.
  final VoidCallback onRetry;

  static ThemeData _theme(Brightness brightness) =>
      AppTheme.build(AppTheme.scheme(SeedPalette.blue.color, brightness));

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    localeListResolutionCallback: resolveAppLocale,
    home: Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Builder(
              builder: (context) => EmptyState(
                icon: Icons.error_outline_rounded,
                title: context.l10n.errorStartupTitle,
                message: context.l10n.errorStartupMessage,
                action: FilledButton(
                  onPressed: onRetry,
                  child: Text(context.l10n.commonRetry),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
