// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habits_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitsFilter {

 HabitStatusFilter get status; String get query;
/// Create a copy of HabitsFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitsFilterCopyWith<HabitsFilter> get copyWith => _$HabitsFilterCopyWithImpl<HabitsFilter>(this as HabitsFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitsFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitsFilter&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as HabitsFilter;
  return Object.hash(runtimeType,_this.status,_this.query);
}

@override
String toString() {
  final _this = this as HabitsFilter;
  return 'HabitsFilter(status: ${_this.status}, query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $HabitsFilterCopyWith<$Res>  {
  factory $HabitsFilterCopyWith(HabitsFilter value, $Res Function(HabitsFilter) _then) = _$HabitsFilterCopyWithImpl;
@useResult
$Res call({
 HabitStatusFilter status, String query
});




}
/// @nodoc
class _$HabitsFilterCopyWithImpl<$Res>
    implements $HabitsFilterCopyWith<$Res> {
  _$HabitsFilterCopyWithImpl(this._self, this._then);

  final HabitsFilter _self;
  final $Res Function(HabitsFilter) _then;

/// Create a copy of HabitsFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,}) {
  return _then(HabitsFilter(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitStatusFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitsFilter].
extension HabitsFilterPatterns on HabitsFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitsFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitsFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitsFilter value)  $default,){
final _that = this;
switch (_that) {
case _HabitsFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitsFilter value)?  $default,){
final _that = this;
switch (_that) {
case _HabitsFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitStatusFilter status,  String query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitsFilter() when $default != null:
return $default(_that.status,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitStatusFilter status,  String query)  $default,) {final _that = this;
switch (_that) {
case _HabitsFilter():
return $default(_that.status,_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitStatusFilter status,  String query)?  $default,) {final _that = this;
switch (_that) {
case _HabitsFilter() when $default != null:
return $default(_that.status,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _HabitsFilter extends HabitsFilter {
  const _HabitsFilter({this.status = HabitStatusFilter.all, this.query = ''}): super._();
  

@override@JsonKey() final  HabitStatusFilter status;
@override@JsonKey() final  String query;

/// Create a copy of HabitsFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitsFilterCopyWith<_HabitsFilter> get copyWith => __$HabitsFilterCopyWithImpl<_HabitsFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitsFilter&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,query);
}

@override
String toString() {
    return 'HabitsFilter(status: $status, query: $query)';
}


}

/// @nodoc
abstract mixin class _$HabitsFilterCopyWith<$Res> implements $HabitsFilterCopyWith<$Res> {
  factory _$HabitsFilterCopyWith(_HabitsFilter value, $Res Function(_HabitsFilter) _then) = __$HabitsFilterCopyWithImpl;
@override @useResult
$Res call({
 HabitStatusFilter status, String query
});




}
/// @nodoc
class __$HabitsFilterCopyWithImpl<$Res>
    implements _$HabitsFilterCopyWith<$Res> {
  __$HabitsFilterCopyWithImpl(this._self, this._then);

  final _HabitsFilter _self;
  final $Res Function(_HabitsFilter) _then;

/// Create a copy of HabitsFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,}) {
  return _then(_HabitsFilter(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HabitStatusFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
