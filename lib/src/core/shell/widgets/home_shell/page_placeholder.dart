import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';

/// Names a tab while its page doesn't exist.
class PagePlaceholder extends StatelessWidget {
  /// The placeholder of [destination].
  const new({required this.destination, super.key});

  /// The tab it stands for.
  final HomeDestination destination;

  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      destination.label(context.l10n),
      style: Theme.of(context).textTheme.headlineMedium,
    ),
  );
}
