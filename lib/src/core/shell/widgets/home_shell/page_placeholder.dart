import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_app_bar.dart';

/// The header of a tab with no content of its own.
class PagePlaceholder extends StatelessWidget {
  /// The placeholder of [destination].
  const new({required this.destination, super.key});

  /// The tab it stands for.
  final HomeDestination destination;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [PageAppBar(title: destination.label(context.l10n))],
    );
  }
}
