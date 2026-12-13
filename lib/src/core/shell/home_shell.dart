import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_placeholder.dart';

/// The home: one page per [HomeDestination], swiped between. A page is kept
/// once built, so coming back to it costs nothing and keeps its scroll.
class HomeShell extends ConsumerStatefulWidget {
  /// The home with [pages], one for each destination.
  const new({super.key, this.pages = _placeholders});

  /// The pages, in the order of the destinations.
  final List<Widget> pages;

  static const _placeholders = <Widget>[
    PagePlaceholder(destination: HomeDestination.today),
    PagePlaceholder(destination: HomeDestination.tasks),
    PagePlaceholder(destination: HomeDestination.habits),
    PagePlaceholder(destination: HomeDestination.stats),
  ];

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  late int _index = ref.read(homeTabProvider).index;
  late final _pages = PageController(initialPage: _index);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    if (index == _index) return;
    _index = index;
    context.haptic(HapticKind.selection);
    FocusManager.instance.primaryFocus?.unfocus();
    ref.read(homeTabProvider.notifier).select(HomeDestination.values[index]);
  }

  // Sliding across several pages would build each one on the way.
  void _show(int index) {
    if (index == _index) return;
    if (Motion.reduced(context) || (index - _index).abs() > 1) {
      _pages.jumpToPage(index);
    } else {
      _pages.animateToPage(
        index,
        duration: Durations.medium4,
        curve: Easing.emphasizedDecelerate,
      );
    }
  }

  // Lists of one column stay at reading width; the others may grow further.
  static double _maxWidth(HomeDestination destination) =>
      destination == HomeDestination.tasks
      ? AppBreakpoints.readable
      : AppBreakpoints.page;

  @override
  Widget build(BuildContext context) {
    ref.listen(homeTabProvider, (_, next) => _show(next.index));

    return Scaffold(
      body: PageView(
        controller: _pages,
        onPageChanged: _onPageChanged,
        children: [
          for (final destination in HomeDestination.values)
            PageKeepAlive(
              child: ReadableWidth(
                maxWidth: _maxWidth(destination),
                child: widget.pages[destination.index],
              ),
            ),
        ],
      ),
    );
  }
}
