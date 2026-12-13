import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The optional notes of a task.
class NotesField extends StatefulWidget {
  /// A field starting with [initial].
  const new({required this.initial, required this.onChanged, super.key});

  /// The text it opens with.
  final String initial;

  /// Told every change.
  final ValueChanged<String> onChanged;

  /// How tall it grows before scrolling.
  static const maxLines = 3;

  @override
  State<NotesField> createState() => _NotesFieldState();
}

class _NotesFieldState extends State<NotesField> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    maxLines: NotesField.maxLines,
    minLines: 1,
    textCapitalization: TextCapitalization.sentences,
    onChanged: widget.onChanged,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
    decoration: InputDecoration(
      hintText: context.l10n.taskEditorNotesHint,
      prefixIcon: const Icon(Icons.notes_rounded),
    ),
  );
}
