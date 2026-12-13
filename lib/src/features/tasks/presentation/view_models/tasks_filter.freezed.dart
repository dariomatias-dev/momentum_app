// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tasks_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TasksFilter {

 TaskStatusFilter get status; TaskCategory? get category; String get query;
/// Create a copy of TasksFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksFilterCopyWith<TasksFilter> get copyWith => _$TasksFilterCopyWithImpl<TasksFilter>(this as TasksFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TasksFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksFilter&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as TasksFilter;
  return Object.hash(runtimeType,_this.status,_this.category,_this.query);
}

@override
String toString() {
  final _this = this as TasksFilter;
  return 'TasksFilter(status: ${_this.status}, category: ${_this.category}, query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $TasksFilterCopyWith<$Res>  {
  factory $TasksFilterCopyWith(TasksFilter value, $Res Function(TasksFilter) _then) = _$TasksFilterCopyWithImpl;
@useResult
$Res call({
 TaskStatusFilter status, TaskCategory? category, String query
});




}
/// @nodoc
class _$TasksFilterCopyWithImpl<$Res>
    implements $TasksFilterCopyWith<$Res> {
  _$TasksFilterCopyWithImpl(this._self, this._then);

  final TasksFilter _self;
  final $Res Function(TasksFilter) _then;

/// Create a copy of TasksFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? category = freezed,Object? query = null,}) {
  return _then(TasksFilter(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TasksFilter].
extension TasksFilterPatterns on TasksFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TasksFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasksFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TasksFilter value)  $default,){
final _that = this;
switch (_that) {
case _TasksFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TasksFilter value)?  $default,){
final _that = this;
switch (_that) {
case _TasksFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskStatusFilter status,  TaskCategory? category,  String query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasksFilter() when $default != null:
return $default(_that.status,_that.category,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskStatusFilter status,  TaskCategory? category,  String query)  $default,) {final _that = this;
switch (_that) {
case _TasksFilter():
return $default(_that.status,_that.category,_that.query);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskStatusFilter status,  TaskCategory? category,  String query)?  $default,) {final _that = this;
switch (_that) {
case _TasksFilter() when $default != null:
return $default(_that.status,_that.category,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _TasksFilter extends TasksFilter {
  const _TasksFilter({this.status = TaskStatusFilter.open, this.category, this.query = ''}): super._();
  

@override@JsonKey() final  TaskStatusFilter status;
@override final  TaskCategory? category;
@override@JsonKey() final  String query;

/// Create a copy of TasksFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasksFilterCopyWith<_TasksFilter> get copyWith => __$TasksFilterCopyWithImpl<_TasksFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasksFilter&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,category,query);
}

@override
String toString() {
    return 'TasksFilter(status: $status, category: $category, query: $query)';
}


}

/// @nodoc
abstract mixin class _$TasksFilterCopyWith<$Res> implements $TasksFilterCopyWith<$Res> {
  factory _$TasksFilterCopyWith(_TasksFilter value, $Res Function(_TasksFilter) _then) = __$TasksFilterCopyWithImpl;
@override @useResult
$Res call({
 TaskStatusFilter status, TaskCategory? category, String query
});




}
/// @nodoc
class __$TasksFilterCopyWithImpl<$Res>
    implements _$TasksFilterCopyWith<$Res> {
  __$TasksFilterCopyWithImpl(this._self, this._then);

  final _TasksFilter _self;
  final $Res Function(_TasksFilter) _then;

/// Create a copy of TasksFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? category = freezed,Object? query = null,}) {
  return _then(_TasksFilter(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory?,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
