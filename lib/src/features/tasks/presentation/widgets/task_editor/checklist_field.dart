import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';

/// The checklist of a task: check, remove and add items.
class ChecklistField extends StatefulWidget {
  /// The [items] and the field for a new one.
  const new({
    required this.items,
    required this.onAdd,
    required this.onToggle,
    required this.onRemove,
    super.key,
  });

  /// The items, in order.
  final List<Subtask> items;

  /// Told the title of a new item.
  final ValueChanged<String> onAdd;

  /// Told the id of an item to check or uncheck.
  final ValueChanged<String> onToggle;

  /// Told the id of an item to remove.
  final ValueChanged<String> onRemove;

  @override
  State<ChecklistField> createState() => _ChecklistFieldState();
}

class _ChecklistFieldState extends State<ChecklistField> {
  static const _headerPadding = EdgeInsets.fromLTRB(
    AppSpacing.xs,
    AppSpacing.lgXl,
    AppSpacing.xs,
    AppSpacing.xs,
  );

  final _input = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  // The focus stays, so the next item can be typed right away.
  void _add() {
    if (_input.text.trim().isEmpty) return;
    widget.onAdd(_input.text);
    _input.clear();
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Column(
      children: [
        SectionHeader(l10n.taskEditorChecklist, padding: _headerPadding),
        for (final item in widget.items)
          Row(
            key: ValueKey(item.id),
            children: [
              Expanded(
                child: MergeSemantics(
                  child: Row(
                    children: [
                      Checkbox(
                        value: item.done,
                        onChanged: (_) => widget.onToggle(item.id),
                      ),
                      Expanded(
                        child: Text(
                          item.title,
                          style: text.bodyLarge?.copyWith(
                            decoration: item.done
                                ? TextDecoration.lineThrough
                                : null,
                            color: item.done ? scheme.onSurfaceVariant : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.taskEditorRemoveItem,
                icon: const Icon(Icons.close_rounded, size: AppSizes.iconLg),
                onPressed: () => widget.onRemove(item.id),
              ),
            ],
          ),
        TextField(
          controller: _input,
          focusNode: _focus,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          // Without this the done key would move the focus away.
          onEditingComplete: _add,
          onTapOutside: (_) => _focus.unfocus(),
          decoration: InputDecoration(
            hintText: l10n.taskEditorAddItem,
            prefixIcon: const Icon(Icons.add_rounded),
            suffixIcon: ListenableBuilder(
              listenable: _input,
              builder: (context, _) => _input.text.trim().isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: l10n.commonAdd,
                      icon: const Icon(Icons.keyboard_return_rounded),
                      onPressed: _add,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
