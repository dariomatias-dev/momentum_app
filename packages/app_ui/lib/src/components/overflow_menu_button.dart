import 'package:app_ui/src/components/overflow_menu_item.dart';
import 'package:material_ui/material_ui.dart';

/// A "more options" button that opens a Material menu anchored to it.
class OverflowMenuButton extends StatelessWidget {
  /// A button listing [items].
  const new({required this.items, required this.tooltip, super.key});

  /// The entries.
  final List<OverflowMenuItem> items;

  /// Tooltip and accessible name of the button.
  final String tooltip;

  /// Shift of the menu towards the start, so it opens inside the screen from
  /// a button at its end.
  static const menuOffset = Offset(-120, 0);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return MenuAnchor(
      alignmentOffset: menuOffset,
      menuChildren: [
        for (final item in items)
          MenuItemButton(
            leadingIcon: Icon(
              item.icon,
              color: item.destructive ? cs.error : null,
            ),
            onPressed: item.onPressed,
            child: Text(
              item.label,
              style: item.destructive ? TextStyle(color: cs.error) : null,
            ),
          ),
      ],
      builder: (context, menu, _) => IconButton(
        tooltip: tooltip,
        icon: const Icon(Icons.more_vert_rounded),
        onPressed: () => menu.isOpen ? menu.close() : menu.open(),
      ),
    );
  }
}
