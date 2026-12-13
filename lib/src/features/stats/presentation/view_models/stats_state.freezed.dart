// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatsState {

 DateTime get today; MomentumScore get score;/// Tasks completed on each of the last 7 days, oldest first.
 List<int> get week;/// Tasks and habits done per day, oldest first, ending today.
 List<int> get activity; Map<TaskCategory, int> get categories;/// Weekday with the most done, when there is any.
 int? get bestWeekday;/// Longest running streak.
 int get bestStreak;/// The habit holding [bestStreak], when there is one.
 Habit? get streakHabit;/// Tasks completed in 30 days.
 int get done30;/// Habits with their rate of 30 days, best first.
 List<(Habit, double,)> get habitRates;/// Milestones: the reached ones first, then by closeness to the goal.
 List<Achievement> get achievements; WeekSummary get weekSummary;
/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsStateCopyWith<StatsState> get copyWith => _$StatsStateCopyWithImpl<StatsState>(this as StatsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsState&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.week, _this.week)&&const DeepCollectionEquality().equals(other.activity, _this.activity)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.bestWeekday, _this.bestWeekday) || other.bestWeekday == _this.bestWeekday)&&(identical(other.bestStreak, _this.bestStreak) || other.bestStreak == _this.bestStreak)&&(identical(other.streakHabit, _this.streakHabit) || other.streakHabit == _this.streakHabit)&&(identical(other.done30, _this.done30) || other.done30 == _this.done30)&&const DeepCollectionEquality().equals(other.habitRates, _this.habitRates)&&const DeepCollectionEquality().equals(other.achievements, _this.achievements)&&(identical(other.weekSummary, _this.weekSummary) || other.weekSummary == _this.weekSummary));
}


@override
int get hashCode {
  final _this = this as StatsState;
  return Object.hash(runtimeType,_this.today,_this.score,const DeepCollectionEquality().hash(_this.week),const DeepCollectionEquality().hash(_this.activity),const DeepCollectionEquality().hash(_this.categories),_this.bestWeekday,_this.bestStreak,_this.streakHabit,_this.done30,const DeepCollectionEquality().hash(_this.habitRates),const DeepCollectionEquality().hash(_this.achievements),_this.weekSummary);
}

@override
String toString() {
  final _this = this as StatsState;
  return 'StatsState(today: ${_this.today}, score: ${_this.score}, week: ${_this.week}, activity: ${_this.activity}, categories: ${_this.categories}, bestWeekday: ${_this.bestWeekday}, bestStreak: ${_this.bestStreak}, streakHabit: ${_this.streakHabit}, done30: ${_this.done30}, habitRates: ${_this.habitRates}, achievements: ${_this.achievements}, weekSummary: ${_this.weekSummary})';
}


}

/// @nodoc
abstract mixin class $StatsStateCopyWith<$Res>  {
  factory $StatsStateCopyWith(StatsState value, $Res Function(StatsState) _then) = _$StatsStateCopyWithImpl;
@useResult
$Res call({
 DateTime today, MomentumScore score, List<int> week, List<int> activity, Map<TaskCategory, int> categories, int? bestWeekday, int bestStreak, Habit? streakHabit, int done30, List<(Habit, double,)> habitRates, List<Achievement> achievements, WeekSummary weekSummary
});


$HabitCopyWith<$Res>? get streakHabit;

}
/// @nodoc
class _$StatsStateCopyWithImpl<$Res>
    implements $StatsStateCopyWith<$Res> {
  _$StatsStateCopyWithImpl(this._self, this._then);

  final StatsState _self;
  final $Res Function(StatsState) _then;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? score = null,Object? week = null,Object? activity = null,Object? categories = null,Object? bestWeekday = freezed,Object? bestStreak = null,Object? streakHabit = freezed,Object? done30 = null,Object? habitRates = null,Object? achievements = null,Object? weekSummary = null,}) {
  return _then(StatsState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as MomentumScore,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as List<int>,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as List<int>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Map<TaskCategory, int>,bestWeekday: freezed == bestWeekday ? _self.bestWeekday : bestWeekday // ignore: cast_nullable_to_non_nullable
as int?,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,streakHabit: freezed == streakHabit ? _self.streakHabit : streakHabit // ignore: cast_nullable_to_non_nullable
as Habit?,done30: null == done30 ? _self.done30 : done30 // ignore: cast_nullable_to_non_nullable
as int,habitRates: null == habitRates ? _self.habitRates : habitRates // ignore: cast_nullable_to_non_nullable
as List<(Habit, double,)>,achievements: null == achievements ? _self.achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<Achievement>,weekSummary: null == weekSummary ? _self.weekSummary : weekSummary // ignore: cast_nullable_to_non_nullable
as WeekSummary,
  ));
}
/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get streakHabit {
    if (_self.streakHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.streakHabit!, (value) {
    return _then(_self.copyWith(streakHabit: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatsState].
extension StatsStatePatterns on StatsState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsState value)  $default,){
final _that = this;
switch (_that) {
case _StatsState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsState value)?  $default,){
final _that = this;
switch (_that) {
case _StatsState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  MomentumScore score,  List<int> week,  List<int> activity,  Map<TaskCategory, int> categories,  int? bestWeekday,  int bestStreak,  Habit? streakHabit,  int done30,  List<(Habit, double,)> habitRates,  List<Achievement> achievements,  WeekSummary weekSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsState() when $default != null:
return $default(_that.today,_that.score,_that.week,_that.activity,_that.categories,_that.bestWeekday,_that.bestStreak,_that.streakHabit,_that.done30,_that.habitRates,_that.achievements,_that.weekSummary);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  MomentumScore score,  List<int> week,  List<int> activity,  Map<TaskCategory, int> categories,  int? bestWeekday,  int bestStreak,  Habit? streakHabit,  int done30,  List<(Habit, double,)> habitRates,  List<Achievement> achievements,  WeekSummary weekSummary)  $default,) {final _that = this;
switch (_that) {
case _StatsState():
return $default(_that.today,_that.score,_that.week,_that.activity,_that.categories,_that.bestWeekday,_that.bestStreak,_that.streakHabit,_that.done30,_that.habitRates,_that.achievements,_that.weekSummary);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  MomentumScore score,  List<int> week,  List<int> activity,  Map<TaskCategory, int> categories,  int? bestWeekday,  int bestStreak,  Habit? streakHabit,  int done30,  List<(Habit, double,)> habitRates,  List<Achievement> achievements,  WeekSummary weekSummary)?  $default,) {final _that = this;
switch (_that) {
case _StatsState() when $default != null:
return $default(_that.today,_that.score,_that.week,_that.activity,_that.categories,_that.bestWeekday,_that.bestStreak,_that.streakHabit,_that.done30,_that.habitRates,_that.achievements,_that.weekSummary);case _:
  return null;

}
}

}

/// @nodoc


class _StatsState extends StatsState {
  const _StatsState({required this.today, required this.score, required  List<int> week, required  List<int> activity, required  Map<TaskCategory, int> categories, required this.bestWeekday, required this.bestStreak, required this.streakHabit, required this.done30, required  List<(Habit, double,)> habitRates, required  List<Achievement> achievements, required this.weekSummary}): _week = week,_activity = activity,_categories = categories,_habitRates = habitRates,_achievements = achievements,super._();
  

@override final  DateTime today;
@override final  MomentumScore score;
/// Tasks completed on each of the last 7 days, oldest first.
 final  List<int> _week;
/// Tasks completed on each of the last 7 days, oldest first.
@override List<int> get week {
  if (_week is EqualUnmodifiableListView) return _week;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_week);
}

/// Tasks and habits done per day, oldest first, ending today.
 final  List<int> _activity;
/// Tasks and habits done per day, oldest first, ending today.
@override List<int> get activity {
  if (_activity is EqualUnmodifiableListView) return _activity;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activity);
}

 final  Map<TaskCategory, int> _categories;
@override Map<TaskCategory, int> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}

/// Weekday with the most done, when there is any.
@override final  int? bestWeekday;
/// Longest running streak.
@override final  int bestStreak;
/// The habit holding [bestStreak], when there is one.
@override final  Habit? streakHabit;
/// Tasks completed in 30 days.
@override final  int done30;
/// Habits with their rate of 30 days, best first.
 final  List<(Habit, double,)> _habitRates;
/// Habits with their rate of 30 days, best first.
@override List<(Habit, double,)> get habitRates {
  if (_habitRates is EqualUnmodifiableListView) return _habitRates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitRates);
}

/// Milestones: the reached ones first, then by closeness to the goal.
 final  List<Achievement> _achievements;
/// Milestones: the reached ones first, then by closeness to the goal.
@override List<Achievement> get achievements {
  if (_achievements is EqualUnmodifiableListView) return _achievements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_achievements);
}

@override final  WeekSummary weekSummary;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsStateCopyWith<_StatsState> get copyWith => __$StatsStateCopyWithImpl<_StatsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsState&&(identical(other.today, today) || other.today == today)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.week, _week)&&const DeepCollectionEquality().equals(other.activity, _activity)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.bestWeekday, bestWeekday) || other.bestWeekday == bestWeekday)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.streakHabit, streakHabit) || other.streakHabit == streakHabit)&&(identical(other.done30, done30) || other.done30 == done30)&&const DeepCollectionEquality().equals(other.habitRates, _habitRates)&&const DeepCollectionEquality().equals(other.achievements, _achievements)&&(identical(other.weekSummary, weekSummary) || other.weekSummary == weekSummary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,score,const DeepCollectionEquality().hash(_week),const DeepCollectionEquality().hash(_activity),const DeepCollectionEquality().hash(_categories),bestWeekday,bestStreak,streakHabit,done30,const DeepCollectionEquality().hash(_habitRates),const DeepCollectionEquality().hash(_achievements),weekSummary);
}

@override
String toString() {
    return 'StatsState(today: $today, score: $score, week: $week, activity: $activity, categories: $categories, bestWeekday: $bestWeekday, bestStreak: $bestStreak, streakHabit: $streakHabit, done30: $done30, habitRates: $habitRates, achievements: $achievements, weekSummary: $weekSummary)';
}


}

/// @nodoc
abstract mixin class _$StatsStateCopyWith<$Res> implements $StatsStateCopyWith<$Res> {
  factory _$StatsStateCopyWith(_StatsState value, $Res Function(_StatsState) _then) = __$StatsStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, MomentumScore score, List<int> week, List<int> activity, Map<TaskCategory, int> categories, int? bestWeekday, int bestStreak, Habit? streakHabit, int done30, List<(Habit, double,)> habitRates, List<Achievement> achievements, WeekSummary weekSummary
});


@override $HabitCopyWith<$Res>? get streakHabit;

}
/// @nodoc
class __$StatsStateCopyWithImpl<$Res>
    implements _$StatsStateCopyWith<$Res> {
  __$StatsStateCopyWithImpl(this._self, this._then);

  final _StatsState _self;
  final $Res Function(_StatsState) _then;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? score = null,Object? week = null,Object? activity = null,Object? categories = null,Object? bestWeekday = freezed,Object? bestStreak = null,Object? streakHabit = freezed,Object? done30 = null,Object? habitRates = null,Object? achievements = null,Object? weekSummary = null,}) {
  return _then(_StatsState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as MomentumScore,week: null == week ? _self._week : week // ignore: cast_nullable_to_non_nullable
as List<int>,activity: null == activity ? _self._activity : activity // ignore: cast_nullable_to_non_nullable
as List<int>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<TaskCategory, int>,bestWeekday: freezed == bestWeekday ? _self.bestWeekday : bestWeekday // ignore: cast_nullable_to_non_nullable
as int?,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,streakHabit: freezed == streakHabit ? _self.streakHabit : streakHabit // ignore: cast_nullable_to_non_nullable
as Habit?,done30: null == done30 ? _self.done30 : done30 // ignore: cast_nullable_to_non_nullable
as int,habitRates: null == habitRates ? _self._habitRates : habitRates // ignore: cast_nullable_to_non_nullable
as List<(Habit, double,)>,achievements: null == achievements ? _self._achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<Achievement>,weekSummary: null == weekSummary ? _self.weekSummary : weekSummary // ignore: cast_nullable_to_non_nullable
as WeekSummary,
  ));
}

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get streakHabit {
    if (_self.streakHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.streakHabit!, (value) {
    return _then(_self.copyWith(streakHabit: value));
  });
}
}

// dart format on
