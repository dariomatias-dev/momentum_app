// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationPayload {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPayload);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPayload()';
}


}

/// @nodoc
class $NotificationPayloadCopyWith<$Res>  {
$NotificationPayloadCopyWith(NotificationPayload _, $Res Function(NotificationPayload) __);
}


/// Adds pattern-matching-related methods to [NotificationPayload].
extension NotificationPayloadPatterns on NotificationPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HabitPayload value)?  habit,TResult Function( TaskPayload value)?  task,TResult Function( SummaryPayload value)?  summary,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HabitPayload() when habit != null:
return habit(_that);case TaskPayload() when task != null:
return task(_that);case SummaryPayload() when summary != null:
return summary(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HabitPayload value)  habit,required TResult Function( TaskPayload value)  task,required TResult Function( SummaryPayload value)  summary,}){
final _that = this;
switch (_that) {
case HabitPayload():
return habit(_that);case TaskPayload():
return task(_that);case SummaryPayload():
return summary(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HabitPayload value)?  habit,TResult? Function( TaskPayload value)?  task,TResult? Function( SummaryPayload value)?  summary,}){
final _that = this;
switch (_that) {
case HabitPayload() when habit != null:
return habit(_that);case TaskPayload() when task != null:
return task(_that);case SummaryPayload() when summary != null:
return summary(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id)?  habit,TResult Function( String id)?  task,TResult Function()?  summary,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HabitPayload() when habit != null:
return habit(_that.id);case TaskPayload() when task != null:
return task(_that.id);case SummaryPayload() when summary != null:
return summary();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id)  habit,required TResult Function( String id)  task,required TResult Function()  summary,}) {final _that = this;
switch (_that) {
case HabitPayload():
return habit(_that.id);case TaskPayload():
return task(_that.id);case SummaryPayload():
return summary();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id)?  habit,TResult? Function( String id)?  task,TResult? Function()?  summary,}) {final _that = this;
switch (_that) {
case HabitPayload() when habit != null:
return habit(_that.id);case TaskPayload() when task != null:
return task(_that.id);case SummaryPayload() when summary != null:
return summary();case _:
  return null;

}
}

}

/// @nodoc


class HabitPayload extends NotificationPayload {
  const HabitPayload(this.id): super._();
  

 final  String id;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitPayloadCopyWith<HabitPayload> get copyWith => _$HabitPayloadCopyWithImpl<HabitPayload>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPayload&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationPayload.habit(id: $id)';
}


}

/// @nodoc
abstract mixin class $HabitPayloadCopyWith<$Res> implements $NotificationPayloadCopyWith<$Res> {
  factory $HabitPayloadCopyWith(HabitPayload value, $Res Function(HabitPayload) _then) = _$HabitPayloadCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$HabitPayloadCopyWithImpl<$Res>
    implements $HabitPayloadCopyWith<$Res> {
  _$HabitPayloadCopyWithImpl(this._self, this._then);

  final HabitPayload _self;
  final $Res Function(HabitPayload) _then;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(HabitPayload(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TaskPayload extends NotificationPayload {
  const TaskPayload(this.id): super._();
  

 final  String id;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskPayloadCopyWith<TaskPayload> get copyWith => _$TaskPayloadCopyWithImpl<TaskPayload>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskPayload&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationPayload.task(id: $id)';
}


}

/// @nodoc
abstract mixin class $TaskPayloadCopyWith<$Res> implements $NotificationPayloadCopyWith<$Res> {
  factory $TaskPayloadCopyWith(TaskPayload value, $Res Function(TaskPayload) _then) = _$TaskPayloadCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$TaskPayloadCopyWithImpl<$Res>
    implements $TaskPayloadCopyWith<$Res> {
  _$TaskPayloadCopyWithImpl(this._self, this._then);

  final TaskPayload _self;
  final $Res Function(TaskPayload) _then;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(TaskPayload(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SummaryPayload extends NotificationPayload {
  const SummaryPayload(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryPayload);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationPayload.summary()';
}


}




// dart format on
