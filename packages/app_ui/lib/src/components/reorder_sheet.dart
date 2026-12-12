import 'package:app_ui/src/components/sheet_spacing.dart';
import 'package:app_ui/src/theme/app_surfaces.dart';
import 'package:app_ui/src/tokens/app_elevations.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Share of the screen height a reorder sheet may take.
const reorderSheetMaxHeight = 0.8;

/// Bottom sheet to reorder [items] by dragging their handles.
///
/// Resolves to the new order, or null when dismissed without saving. [items]
/// is not modified. Each item must be unique, since it identifies its row.
Future<List<T>?> showReorderSheet<T>(
  BuildContext context, {
  required String title,
  required String hint,
  required String saveLabel,
  required List<T> items,
  required String Function(T) label,
  required Widget Function(T) leading,
}) => showModalBottomSheet<List<T>>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  builder: (_) => _ReorderSheet<T>(
    title: title,
    hint: hint,
    saveLabel: saveLabel,
    items: items,
    label: label,
    leading: leading,
  ),
);

class _ReorderSheet<T> extends StatefulWidget {
  const new({
    required this.title,
    required this.hint,
    required this.saveLabel,
    required this.items,
    required this.label,
    required this.leading,
  });

  final String title;
  final String hint;
  final String saveLabel;
  final List<T> items;
  final String Function(T) label;
  final Widget Function(T) leading;

  @override
  State<_ReorderSheet<T>> createState() => _ReorderSheetState<T>();
}

class _ReorderSheetState<T> extends State<_ReorderSheet<T>> {
  late final List<T> _items = [...widget.items];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * reorderSheetMaxHeight,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lgXl,
              0,
              AppSpacing.lgXl,
              AppSpacing.xs,
            ),
            child: Text(widget.title, style: text.titleLarge),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lgXl,
              0,
              AppSpacing.lgXl,
              AppSpacing.sm,
            ),
            child: Text(
              widget.hint,
              style: text.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
          Flexible(
            child: ReorderableListView.builder(
              shrinkWrap: true,
              buildDefaultDragHandles: false,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: _items.length,
              proxyDecorator: (child, _, _) => Material(
                elevation: AppElevations.overlay,
                color: cs.card,
                borderRadius: BorderRadius.circular(AppRadius.large),
                child: child,
              ),
              onReorderItem: (from, to) => setState(() {
                _items.insert(to, _items.removeAt(from));
              }),
              itemBuilder: (context, i) {
                final item = _items[i];
                return ListTile(
                  key: ValueKey(item),
                  leading: widget.leading(item),
                  title: Text(
                    widget.label(item),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: ReorderableDragStartListener(
                    index: i,
                    child: const Padding(
                      padding: EdgeInsets.all(AppSpacing.sm),
                      child: Icon(Icons.drag_handle_rounded),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lgXl,
              AppSpacing.smMd,
              AppSpacing.lgXl,
              sheetBottomGap(context),
            ),
            child: FilledButton(
              clipBehavior: Clip.antiAlias,
              onPressed: () => Navigator.pop(context, _items),
              child: Text(widget.saveLabel),
            ),
          ),
        ],
      ),
    );
  }
}
