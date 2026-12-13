import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/navigation/navigators/settings_navigator.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The button of a page header that opens the settings.
class SettingsAction extends StatelessWidget {
  /// The settings button.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: AppSpacing.sm),
    child: IconButton(
      tooltip: context.l10n.shellSettings,
      icon: const Icon(Icons.tune_rounded),
      onPressed: () => unawaited(SettingsNavigator.openSettings(context)),
    ),
  );
}
