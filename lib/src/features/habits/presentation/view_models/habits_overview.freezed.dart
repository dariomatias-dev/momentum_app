// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habits_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitsOverview {

/// Current streak per habit id.
 Map<String, int> get streaks;/// Habits expected today.
 int get scheduled;/// Those of them already done.
 int get done;
/// Create a copy of HabitsOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitsOverviewCopyWith<HabitsOverview> get copyWith => _$HabitsOverviewCopyWithImpl<HabitsOverview>(this as HabitsOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitsOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitsOverview&&const DeepCollectionEquality().equals(other.streaks, _this.streaks)&&(identical(other.scheduled, _this.scheduled) || other.scheduled == _this.scheduled)&&(identical(other.done, _this.done) || other.done == _this.done));
}


@override
int get hashCode {
  final _this = this as HabitsOverview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.streaks),_this.scheduled,_this.done);
}

@override
String toString() {
  final _this = this as HabitsOverview;
  return 'HabitsOverview(streaks: ${_this.streaks}, scheduled: ${_this.scheduled}, done: ${_this.done})';
}


}

/// @nodoc
abstract mixin class $HabitsOverviewCopyWith<$Res>  {
  factory $HabitsOverviewCopyWith(HabitsOverview value, $Res Function(HabitsOverview) _then) = _$HabitsOverviewCopyWithImpl;
@useResult
$Res call({
 Map<String, int> streaks, int scheduled, int done
});




}
/// @nodoc
class _$HabitsOverviewCopyWithImpl<$Res>
    implements $HabitsOverviewCopyWith<$Res> {
  _$HabitsOverviewCopyWithImpl(this._self, this._then);

  final HabitsOverview _self;
  final $Res Function(HabitsOverview) _then;

/// Create a copy of HabitsOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? streaks = null,Object? scheduled = null,Object? done = null,}) {
  return _then(HabitsOverview(
streaks: null == streaks ? _self.streaks : streaks // ignore: cast_nullable_to_non_nullable
as Map<String, int>,scheduled: null == scheduled ? _self.scheduled : scheduled // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitsOverview].
extension HabitsOverviewPatterns on HabitsOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitsOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitsOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitsOverview value)  $default,){
final _that = this;
switch (_that) {
case _HabitsOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitsOverview value)?  $default,){
final _that = this;
switch (_that) {
case _HabitsOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> streaks,  int scheduled,  int done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitsOverview() when $default != null:
return $default(_that.streaks,_that.scheduled,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, int> streaks,  int scheduled,  int done)  $default,) {final _that = this;
switch (_that) {
case _HabitsOverview():
return $default(_that.streaks,_that.scheduled,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, int> streaks,  int scheduled,  int done)?  $default,) {final _that = this;
switch (_that) {
case _HabitsOverview() when $default != null:
return $default(_that.streaks,_that.scheduled,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _HabitsOverview extends HabitsOverview {
  const _HabitsOverview({required  Map<String, int> streaks, required this.scheduled, required this.done}): _streaks = streaks,super._();
  

/// Current streak per habit id.
 final  Map<String, int> _streaks;
/// Current streak per habit id.
@override Map<String, int> get streaks {
  if (_streaks is EqualUnmodifiableMapView) return _streaks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_streaks);
}

/// Habits expected today.
@override final  int scheduled;
/// Those of them already done.
@override final  int done;

/// Create a copy of HabitsOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitsOverviewCopyWith<_HabitsOverview> get copyWith => __$HabitsOverviewCopyWithImpl<_HabitsOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitsOverview&&const DeepCollectionEquality().equals(other.streaks, _streaks)&&(identical(other.scheduled, scheduled) || other.scheduled == scheduled)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_streaks),scheduled,done);
}

@override
String toString() {
    return 'HabitsOverview(streaks: $streaks, scheduled: $scheduled, done: $done)';
}


}

/// @nodoc
abstract mixin class _$HabitsOverviewCopyWith<$Res> implements $HabitsOverviewCopyWith<$Res> {
  factory _$HabitsOverviewCopyWith(_HabitsOverview value, $Res Function(_HabitsOverview) _then) = __$HabitsOverviewCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> streaks, int scheduled, int done
});




}
/// @nodoc
class __$HabitsOverviewCopyWithImpl<$Res>
    implements _$HabitsOverviewCopyWith<$Res> {
  __$HabitsOverviewCopyWithImpl(this._self, this._then);

  final _HabitsOverview _self;
  final $Res Function(_HabitsOverview) _then;

/// Create a copy of HabitsOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? streaks = null,Object? scheduled = null,Object? done = null,}) {
  return _then(_HabitsOverview(
streaks: null == streaks ? _self._streaks : streaks // ignore: cast_nullable_to_non_nullable
as Map<String, int>,scheduled: null == scheduled ? _self.scheduled : scheduled // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
