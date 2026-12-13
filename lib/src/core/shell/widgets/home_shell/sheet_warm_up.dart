import 'package:material_ui/material_ui.dart';

/// Builds [sheets] once, out of sight, right after the screen appears, so the
/// first time one opens its text and fonts are ready and its animation
/// doesn't stutter.
class SheetWarmUp extends StatefulWidget {
  /// Warms up [sheets].
  const new({required this.sheets, super.key});

  /// What will open later.
  final List<Widget> sheets;

  @override
  State<SheetWarmUp> createState() => _SheetWarmUpState();
}

class _SheetWarmUpState extends State<SheetWarmUp> {
  late bool _done = widget.sheets.isEmpty;

  @override
  void initState() {
    super.initState();
    if (_done) return;
    // Two frames: the screen is painted before this work starts.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _done = true);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_done) return const SizedBox.shrink();
    return Offstage(
      child: ExcludeFocus(
        child: Material(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.sheets,
          ),
        ),
      ),
    );
  }
}
