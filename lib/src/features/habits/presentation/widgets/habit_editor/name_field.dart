import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The name of a habit, the one thing it can't be saved without.
class NameField extends StatefulWidget {
  /// A field starting with [initial].
  const new({
    required this.initial,
    required this.onChanged,
    required this.onSubmitted,
    super.key,
    this.autofocus = false,
  });

  /// The text it opens with.
  final String initial;

  /// Told every change.
  final ValueChanged<String> onChanged;

  /// Called on the keyboard's done key.
  final VoidCallback onSubmitted;

  /// Whether to open the keyboard once the sheet is in.
  final bool autofocus;

  @override
  State<NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<NameField> {
  late final _controller = TextEditingController(text: widget.initial);
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    if (!widget.autofocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) focusAfterEntrance(context, _focus);
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    focusNode: _focus,
    textCapitalization: TextCapitalization.sentences,
    textInputAction: TextInputAction.done,
    style: Theme.of(context).textTheme.headlineSmall,
    onChanged: widget.onChanged,
    onSubmitted: (_) => widget.onSubmitted(),
    onTapOutside: (_) => _focus.unfocus(),
    decoration: InputDecoration(
      hintText: context.l10n.habitNameHint,
      filled: false,
      border: InputBorder.none,
      focusedBorder: InputBorder.none,
    ),
  );
}
