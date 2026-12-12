import 'package:flutter/widgets.dart';

/// Keeps a page of a [PageView] or tab view alive off screen, so its
/// scroll position and state survive switching destinations.
class PageKeepAlive extends StatefulWidget {
  /// Keeps [child] alive.
  const new({required this.child, super.key});

  /// The page.
  final Widget child;

  @override
  State<PageKeepAlive> createState() => _PageKeepAliveState();
}

class _PageKeepAliveState extends State<PageKeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
