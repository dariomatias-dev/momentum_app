import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';

/// Root widget of Momentum.
class MomentumApp extends StatelessWidget {
  /// Creates the root widget.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      // The generated list carries the delegates of the Material library of
      // the SDK, which don't translate the widgets of material_ui.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      home: const Scaffold(),
    );
  }
}
