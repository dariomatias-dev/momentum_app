import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_tab_provider.g.dart';

/// The tabs of the home, in the order they are laid out.
enum HomeDestination {
  /// The day.
  today,

  /// Every task.
  tasks,

  /// Every habit.
  habits,

  /// The statistics.
  stats,
}

/// The tab being shown.
@Riverpod(keepAlive: true)
class HomeTab extends _$HomeTab {
  @override
  HomeDestination build() => HomeDestination.today;

  /// Shows [destination].
  // An intent called on the notifier, like those of the view models.
  // ignore: use_setters_to_change_properties
  void select(HomeDestination destination) => state = destination;
}
