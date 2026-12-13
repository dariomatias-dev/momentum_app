// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_detail_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitDetailStats {

 DateTime get today;/// The day the habit was created.
 DateTime get created; bool get doneToday; bool get skippedToday; int get currentStreak; int get bestStreak;/// Share of the due days done in the last 30, from 0 to 1.
 double get rate30;/// Completions per weekday over the last 8 weeks, Monday first.
 List<int> get perWeekday;
/// Create a copy of HabitDetailStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitDetailStatsCopyWith<HabitDetailStats> get copyWith => _$HabitDetailStatsCopyWithImpl<HabitDetailStats>(this as HabitDetailStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitDetailStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDetailStats&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.created, _this.created) || other.created == _this.created)&&(identical(other.doneToday, _this.doneToday) || other.doneToday == _this.doneToday)&&(identical(other.skippedToday, _this.skippedToday) || other.skippedToday == _this.skippedToday)&&(identical(other.currentStreak, _this.currentStreak) || other.currentStreak == _this.currentStreak)&&(identical(other.bestStreak, _this.bestStreak) || other.bestStreak == _this.bestStreak)&&(identical(other.rate30, _this.rate30) || other.rate30 == _this.rate30)&&const DeepCollectionEquality().equals(other.perWeekday, _this.perWeekday));
}


@override
int get hashCode {
  final _this = this as HabitDetailStats;
  return Object.hash(runtimeType,_this.today,_this.created,_this.doneToday,_this.skippedToday,_this.currentStreak,_this.bestStreak,_this.rate30,const DeepCollectionEquality().hash(_this.perWeekday));
}

@override
String toString() {
  final _this = this as HabitDetailStats;
  return 'HabitDetailStats(today: ${_this.today}, created: ${_this.created}, doneToday: ${_this.doneToday}, skippedToday: ${_this.skippedToday}, currentStreak: ${_this.currentStreak}, bestStreak: ${_this.bestStreak}, rate30: ${_this.rate30}, perWeekday: ${_this.perWeekday})';
}


}

/// @nodoc
abstract mixin class $HabitDetailStatsCopyWith<$Res>  {
  factory $HabitDetailStatsCopyWith(HabitDetailStats value, $Res Function(HabitDetailStats) _then) = _$HabitDetailStatsCopyWithImpl;
@useResult
$Res call({
 DateTime today, DateTime created, bool doneToday, bool skippedToday, int currentStreak, int bestStreak, double rate30, List<int> perWeekday
});




}
/// @nodoc
class _$HabitDetailStatsCopyWithImpl<$Res>
    implements $HabitDetailStatsCopyWith<$Res> {
  _$HabitDetailStatsCopyWithImpl(this._self, this._then);

  final HabitDetailStats _self;
  final $Res Function(HabitDetailStats) _then;

/// Create a copy of HabitDetailStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? created = null,Object? doneToday = null,Object? skippedToday = null,Object? currentStreak = null,Object? bestStreak = null,Object? rate30 = null,Object? perWeekday = null,}) {
  return _then(HabitDetailStats(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime,doneToday: null == doneToday ? _self.doneToday : doneToday // ignore: cast_nullable_to_non_nullable
as bool,skippedToday: null == skippedToday ? _self.skippedToday : skippedToday // ignore: cast_nullable_to_non_nullable
as bool,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,rate30: null == rate30 ? _self.rate30 : rate30 // ignore: cast_nullable_to_non_nullable
as double,perWeekday: null == perWeekday ? _self.perWeekday : perWeekday // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitDetailStats].
extension HabitDetailStatsPatterns on HabitDetailStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitDetailStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitDetailStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitDetailStats value)  $default,){
final _that = this;
switch (_that) {
case _HabitDetailStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitDetailStats value)?  $default,){
final _that = this;
switch (_that) {
case _HabitDetailStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  DateTime created,  bool doneToday,  bool skippedToday,  int currentStreak,  int bestStreak,  double rate30,  List<int> perWeekday)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitDetailStats() when $default != null:
return $default(_that.today,_that.created,_that.doneToday,_that.skippedToday,_that.currentStreak,_that.bestStreak,_that.rate30,_that.perWeekday);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  DateTime created,  bool doneToday,  bool skippedToday,  int currentStreak,  int bestStreak,  double rate30,  List<int> perWeekday)  $default,) {final _that = this;
switch (_that) {
case _HabitDetailStats():
return $default(_that.today,_that.created,_that.doneToday,_that.skippedToday,_that.currentStreak,_that.bestStreak,_that.rate30,_that.perWeekday);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  DateTime created,  bool doneToday,  bool skippedToday,  int currentStreak,  int bestStreak,  double rate30,  List<int> perWeekday)?  $default,) {final _that = this;
switch (_that) {
case _HabitDetailStats() when $default != null:
return $default(_that.today,_that.created,_that.doneToday,_that.skippedToday,_that.currentStreak,_that.bestStreak,_that.rate30,_that.perWeekday);case _:
  return null;

}
}

}

/// @nodoc


class _HabitDetailStats implements HabitDetailStats {
  const _HabitDetailStats({required this.today, required this.created, required this.doneToday, required this.skippedToday, required this.currentStreak, required this.bestStreak, required this.rate30, required  List<int> perWeekday}): _perWeekday = perWeekday;
  

@override final  DateTime today;
/// The day the habit was created.
@override final  DateTime created;
@override final  bool doneToday;
@override final  bool skippedToday;
@override final  int currentStreak;
@override final  int bestStreak;
/// Share of the due days done in the last 30, from 0 to 1.
@override final  double rate30;
/// Completions per weekday over the last 8 weeks, Monday first.
 final  List<int> _perWeekday;
/// Completions per weekday over the last 8 weeks, Monday first.
@override List<int> get perWeekday {
  if (_perWeekday is EqualUnmodifiableListView) return _perWeekday;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perWeekday);
}


/// Create a copy of HabitDetailStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitDetailStatsCopyWith<_HabitDetailStats> get copyWith => __$HabitDetailStatsCopyWithImpl<_HabitDetailStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitDetailStats&&(identical(other.today, today) || other.today == today)&&(identical(other.created, created) || other.created == created)&&(identical(other.doneToday, doneToday) || other.doneToday == doneToday)&&(identical(other.skippedToday, skippedToday) || other.skippedToday == skippedToday)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.rate30, rate30) || other.rate30 == rate30)&&const DeepCollectionEquality().equals(other.perWeekday, _perWeekday));
}


@override
int get hashCode {
    return Object.hash(runtimeType,today,created,doneToday,skippedToday,currentStreak,bestStreak,rate30,const DeepCollectionEquality().hash(_perWeekday));
}

@override
String toString() {
    return 'HabitDetailStats(today: $today, created: $created, doneToday: $doneToday, skippedToday: $skippedToday, currentStreak: $currentStreak, bestStreak: $bestStreak, rate30: $rate30, perWeekday: $perWeekday)';
}


}

/// @nodoc
abstract mixin class _$HabitDetailStatsCopyWith<$Res> implements $HabitDetailStatsCopyWith<$Res> {
  factory _$HabitDetailStatsCopyWith(_HabitDetailStats value, $Res Function(_HabitDetailStats) _then) = __$HabitDetailStatsCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, DateTime created, bool doneToday, bool skippedToday, int currentStreak, int bestStreak, double rate30, List<int> perWeekday
});




}
/// @nodoc
class __$HabitDetailStatsCopyWithImpl<$Res>
    implements _$HabitDetailStatsCopyWith<$Res> {
  __$HabitDetailStatsCopyWithImpl(this._self, this._then);

  final _HabitDetailStats _self;
  final $Res Function(_HabitDetailStats) _then;

/// Create a copy of HabitDetailStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? created = null,Object? doneToday = null,Object? skippedToday = null,Object? currentStreak = null,Object? bestStreak = null,Object? rate30 = null,Object? perWeekday = null,}) {
  return _then(_HabitDetailStats(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime,doneToday: null == doneToday ? _self.doneToday : doneToday // ignore: cast_nullable_to_non_nullable
as bool,skippedToday: null == skippedToday ? _self.skippedToday : skippedToday // ignore: cast_nullable_to_non_nullable
as bool,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,rate30: null == rate30 ? _self.rate30 : rate30 // ignore: cast_nullable_to_non_nullable
as double,perWeekday: null == perWeekday ? _self._perWeekday : perWeekday // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
