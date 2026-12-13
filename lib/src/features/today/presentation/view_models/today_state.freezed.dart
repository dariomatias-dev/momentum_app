// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayState {

 DateTime get today;/// Open tasks, in the order of the day.
 List<Task> get open;/// Tasks finished today.
 List<Task> get done;/// Habits scheduled for today.
 List<Habit> get habits; Progress get progress; MomentumScore get momentum;/// Without any task or habit yet: the welcome shows.
 bool get isEmpty;/// The recap of the week, when it is due.
 WeekSummary? get summary;/// Identifies the week of [summary], to dismiss it.
 String get summaryKey;/// Tasks offered to move to tomorrow; empty when the offer is not due.
 List<Task> get planCandidates;
/// Create a copy of TodayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayStateCopyWith<TodayState> get copyWith => _$TodayStateCopyWithImpl<TodayState>(this as TodayState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TodayState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayState&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.open, _this.open)&&const DeepCollectionEquality().equals(other.done, _this.done)&&const DeepCollectionEquality().equals(other.habits, _this.habits)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.momentum, _this.momentum) || other.momentum == _this.momentum)&&(identical(other.isEmpty, _this.isEmpty) || other.isEmpty == _this.isEmpty)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.summaryKey, _this.summaryKey) || other.summaryKey == _this.summaryKey)&&const DeepCollectionEquality().equals(other.planCandidates, _this.planCandidates));
}


@override
int get hashCode {
  final _this = this as TodayState;
  return Object.hash(runtimeType,_this.today,const DeepCollectionEquality().hash(_this.open),const DeepCollectionEquality().hash(_this.done),const DeepCollectionEquality().hash(_this.habits),_this.progress,_this.momentum,_this.isEmpty,_this.summary,_this.summaryKey,const DeepCollectionEquality().hash(_this.planCandidates));
}

@override
String toString() {
  final _this = this as TodayState;
  return 'TodayState(today: ${_this.today}, open: ${_this.open}, done: ${_this.done}, habits: ${_this.habits}, progress: ${_this.progress}, momentum: ${_this.momentum}, isEmpty: ${_this.isEmpty}, summary: ${_this.summary}, summaryKey: ${_this.summaryKey}, planCandidates: ${_this.planCandidates})';
}


}

/// @nodoc
abstract mixin class $TodayStateCopyWith<$Res>  {
  factory $TodayStateCopyWith(TodayState value, $Res Function(TodayState) _then) = _$TodayStateCopyWithImpl;
@useResult
$Res call({
 DateTime today, List<Task> open, List<Task> done, List<Habit> habits, Progress progress, MomentumScore momentum, bool isEmpty, WeekSummary? summary, String summaryKey, List<Task> planCandidates
});




}
/// @nodoc
class _$TodayStateCopyWithImpl<$Res>
    implements $TodayStateCopyWith<$Res> {
  _$TodayStateCopyWithImpl(this._self, this._then);

  final TodayState _self;
  final $Res Function(TodayState) _then;

/// Create a copy of TodayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? open = null,Object? done = null,Object? habits = null,Object? progress = null,Object? momentum = null,Object? isEmpty = null,Object? summary = freezed,Object? summaryKey = null,Object? planCandidates = null,}) {
  return _then(TodayState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as List<Task>,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as List<Task>,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress,momentum: null == momentum ? _self.momentum : momentum // ignore: cast_nullable_to_non_nullable
as MomentumScore,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as WeekSummary?,summaryKey: null == summaryKey ? _self.summaryKey : summaryKey // ignore: cast_nullable_to_non_nullable
as String,planCandidates: null == planCandidates ? _self.planCandidates : planCandidates // ignore: cast_nullable_to_non_nullable
as List<Task>,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayState].
extension TodayStatePatterns on TodayState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayState value)  $default,){
final _that = this;
switch (_that) {
case _TodayState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayState value)?  $default,){
final _that = this;
switch (_that) {
case _TodayState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  List<Task> open,  List<Task> done,  List<Habit> habits,  Progress progress,  MomentumScore momentum,  bool isEmpty,  WeekSummary? summary,  String summaryKey,  List<Task> planCandidates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayState() when $default != null:
return $default(_that.today,_that.open,_that.done,_that.habits,_that.progress,_that.momentum,_that.isEmpty,_that.summary,_that.summaryKey,_that.planCandidates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  List<Task> open,  List<Task> done,  List<Habit> habits,  Progress progress,  MomentumScore momentum,  bool isEmpty,  WeekSummary? summary,  String summaryKey,  List<Task> planCandidates)  $default,) {final _that = this;
switch (_that) {
case _TodayState():
return $default(_that.today,_that.open,_that.done,_that.habits,_that.progress,_that.momentum,_that.isEmpty,_that.summary,_that.summaryKey,_that.planCandidates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  List<Task> open,  List<Task> done,  List<Habit> habits,  Progress progress,  MomentumScore momentum,  bool isEmpty,  WeekSummary? summary,  String summaryKey,  List<Task> planCandidates)?  $default,) {final _that = this;
switch (_that) {
case _TodayState() when $default != null:
return $default(_that.today,_that.open,_that.done,_that.habits,_that.progress,_that.momentum,_that.isEmpty,_that.summary,_that.summaryKey,_that.planCandidates);case _:
  return null;

}
}

}

/// @nodoc


class _TodayState implements TodayState {
  const _TodayState({required this.today, required  List<Task> open, required  List<Task> done, required  List<Habit> habits, required this.progress, required this.momentum, required this.isEmpty, required this.summary, required this.summaryKey, required  List<Task> planCandidates}): _open = open,_done = done,_habits = habits,_planCandidates = planCandidates;
  

@override final  DateTime today;
/// Open tasks, in the order of the day.
 final  List<Task> _open;
/// Open tasks, in the order of the day.
@override List<Task> get open {
  if (_open is EqualUnmodifiableListView) return _open;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_open);
}

/// Tasks finished today.
 final  List<Task> _done;
/// Tasks finished today.
@override List<Task> get done {
  if (_done is EqualUnmodifiableListView) return _done;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_done);
}

/// Habits scheduled for today.
 final  List<Habit> _habits;
/// Habits scheduled for today.
@override List<Habit> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

@override final  Progress progress;
@override final  MomentumScore momentum;
/// Without any task or habit yet: the welcome shows.
@override final  bool isEmpty;
/// The recap of the week, when it is due.
@override final  WeekSummary? summary;
/// Identifies the week of [summary], to dismiss it.
@override final  String summaryKey;
/// Tasks offered to move to tomorrow; empty when the offer is not due.
 final  List<Task> _planCandidates;
/// Tasks offered to move to tomorrow; empty when the offer is not due.
@override List<Task> get planCandidates {
  if (_planCandidates is EqualUnmodifiableListView) return _planCandidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_planCandidates);
}


/// Create a copy of TodayState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayStateCopyWith<_TodayState> get copyWith => __$TodayStateCopyWithImpl<_TodayState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayState&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.open, _open)&&const DeepCollectionEquality().equals(other.done, _done)&&const DeepCollectionEquality().equals(other.habits, _habits)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.momentum, momentum) || other.momentum == momentum)&&(identical(other.isEmpty, isEmpty) || other.isEmpty == isEmpty)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.summaryKey, summaryKey) || other.summaryKey == summaryKey)&&const DeepCollectionEquality().equals(other.planCandidates, _planCandidates));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,const DeepCollectionEquality().hash(_open),const DeepCollectionEquality().hash(_done),const DeepCollectionEquality().hash(_habits),progress,momentum,isEmpty,summary,summaryKey,const DeepCollectionEquality().hash(_planCandidates));
}

@override
String toString() {
    return 'TodayState(today: $today, open: $open, done: $done, habits: $habits, progress: $progress, momentum: $momentum, isEmpty: $isEmpty, summary: $summary, summaryKey: $summaryKey, planCandidates: $planCandidates)';
}


}

/// @nodoc
abstract mixin class _$TodayStateCopyWith<$Res> implements $TodayStateCopyWith<$Res> {
  factory _$TodayStateCopyWith(_TodayState value, $Res Function(_TodayState) _then) = __$TodayStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, List<Task> open, List<Task> done, List<Habit> habits, Progress progress, MomentumScore momentum, bool isEmpty, WeekSummary? summary, String summaryKey, List<Task> planCandidates
});




}
/// @nodoc
class __$TodayStateCopyWithImpl<$Res>
    implements _$TodayStateCopyWith<$Res> {
  __$TodayStateCopyWithImpl(this._self, this._then);

  final _TodayState _self;
  final $Res Function(_TodayState) _then;

/// Create a copy of TodayState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? open = null,Object? done = null,Object? habits = null,Object? progress = null,Object? momentum = null,Object? isEmpty = null,Object? summary = freezed,Object? summaryKey = null,Object? planCandidates = null,}) {
  return _then(_TodayState(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,open: null == open ? _self._open : open // ignore: cast_nullable_to_non_nullable
as List<Task>,done: null == done ? _self._done : done // ignore: cast_nullable_to_non_nullable
as List<Task>,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress,momentum: null == momentum ? _self.momentum : momentum // ignore: cast_nullable_to_non_nullable
as MomentumScore,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as WeekSummary?,summaryKey: null == summaryKey ? _self.summaryKey : summaryKey // ignore: cast_nullable_to_non_nullable
as String,planCandidates: null == planCandidates ? _self._planCandidates : planCandidates // ignore: cast_nullable_to_non_nullable
as List<Task>,
  ));
}


}

// dart format on
