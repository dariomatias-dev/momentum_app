// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Reminder {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Reminder);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reminder()';
}


}

/// @nodoc
class $ReminderCopyWith<$Res>  {
$ReminderCopyWith(Reminder _, $Res Function(Reminder) __);
}


/// Adds pattern-matching-related methods to [Reminder].
extension ReminderPatterns on Reminder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HabitReminder value)?  habit,TResult Function( TaskReminder value)?  task,TResult Function( SummaryReminder value)?  summary,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HabitReminder() when habit != null:
return habit(_that);case TaskReminder() when task != null:
return task(_that);case SummaryReminder() when summary != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HabitReminder value)  habit,required TResult Function( TaskReminder value)  task,required TResult Function( SummaryReminder value)  summary,}){
final _that = this;
switch (_that) {
case HabitReminder():
return habit(_that);case TaskReminder():
return task(_that);case SummaryReminder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HabitReminder value)?  habit,TResult? Function( TaskReminder value)?  task,TResult? Function( SummaryReminder value)?  summary,}){
final _that = this;
switch (_that) {
case HabitReminder() when habit != null:
return habit(_that);case TaskReminder() when task != null:
return task(_that);case SummaryReminder() when summary != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Habit habit,  int weekday,  int minutes)?  habit,TResult Function( Task task,  DateTime at)?  task,TResult Function( int weekday,  int minutes)?  summary,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HabitReminder() when habit != null:
return habit(_that.habit,_that.weekday,_that.minutes);case TaskReminder() when task != null:
return task(_that.task,_that.at);case SummaryReminder() when summary != null:
return summary(_that.weekday,_that.minutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Habit habit,  int weekday,  int minutes)  habit,required TResult Function( Task task,  DateTime at)  task,required TResult Function( int weekday,  int minutes)  summary,}) {final _that = this;
switch (_that) {
case HabitReminder():
return habit(_that.habit,_that.weekday,_that.minutes);case TaskReminder():
return task(_that.task,_that.at);case SummaryReminder():
return summary(_that.weekday,_that.minutes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Habit habit,  int weekday,  int minutes)?  habit,TResult? Function( Task task,  DateTime at)?  task,TResult? Function( int weekday,  int minutes)?  summary,}) {final _that = this;
switch (_that) {
case HabitReminder() when habit != null:
return habit(_that.habit,_that.weekday,_that.minutes);case TaskReminder() when task != null:
return task(_that.task,_that.at);case SummaryReminder() when summary != null:
return summary(_that.weekday,_that.minutes);case _:
  return null;

}
}

}

/// @nodoc


class HabitReminder extends Reminder {
  const HabitReminder({required this.habit, required this.weekday, required this.minutes}): super._();
  

 final  Habit habit;
 final  int weekday;
 final  int minutes;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitReminderCopyWith<HabitReminder> get copyWith => _$HabitReminderCopyWithImpl<HabitReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitReminder&&(identical(other.habit, habit) || other.habit == habit)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,habit,weekday,minutes);
}

@override
String toString() {
    return 'Reminder.habit(habit: $habit, weekday: $weekday, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $HabitReminderCopyWith<$Res> implements $ReminderCopyWith<$Res> {
  factory $HabitReminderCopyWith(HabitReminder value, $Res Function(HabitReminder) _then) = _$HabitReminderCopyWithImpl;
@useResult
$Res call({
 Habit habit, int weekday, int minutes
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class _$HabitReminderCopyWithImpl<$Res>
    implements $HabitReminderCopyWith<$Res> {
  _$HabitReminderCopyWithImpl(this._self, this._then);

  final HabitReminder _self;
  final $Res Function(HabitReminder) _then;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,Object? weekday = null,Object? minutes = null,}) {
  return _then(HabitReminder(
habit: null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc


class TaskReminder extends Reminder {
  const TaskReminder({required this.task, required this.at}): super._();
  

 final  Task task;
 final  DateTime at;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskReminderCopyWith<TaskReminder> get copyWith => _$TaskReminderCopyWithImpl<TaskReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskReminder&&(identical(other.task, task) || other.task == task)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,task,at);
}

@override
String toString() {
    return 'Reminder.task(task: $task, at: $at)';
}


}

/// @nodoc
abstract mixin class $TaskReminderCopyWith<$Res> implements $ReminderCopyWith<$Res> {
  factory $TaskReminderCopyWith(TaskReminder value, $Res Function(TaskReminder) _then) = _$TaskReminderCopyWithImpl;
@useResult
$Res call({
 Task task, DateTime at
});


$TaskCopyWith<$Res> get task;

}
/// @nodoc
class _$TaskReminderCopyWithImpl<$Res>
    implements $TaskReminderCopyWith<$Res> {
  _$TaskReminderCopyWithImpl(this._self, this._then);

  final TaskReminder _self;
  final $Res Function(TaskReminder) _then;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,Object? at = null,}) {
  return _then(TaskReminder(
task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Task,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskCopyWith<$Res> get task {
  
  return $TaskCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class SummaryReminder extends Reminder {
  const SummaryReminder({required this.weekday, required this.minutes}): super._();
  

 final  int weekday;
 final  int minutes;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummaryReminderCopyWith<SummaryReminder> get copyWith => _$SummaryReminderCopyWithImpl<SummaryReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryReminder&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weekday,minutes);
}

@override
String toString() {
    return 'Reminder.summary(weekday: $weekday, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $SummaryReminderCopyWith<$Res> implements $ReminderCopyWith<$Res> {
  factory $SummaryReminderCopyWith(SummaryReminder value, $Res Function(SummaryReminder) _then) = _$SummaryReminderCopyWithImpl;
@useResult
$Res call({
 int weekday, int minutes
});




}
/// @nodoc
class _$SummaryReminderCopyWithImpl<$Res>
    implements $SummaryReminderCopyWith<$Res> {
  _$SummaryReminderCopyWithImpl(this._self, this._then);

  final SummaryReminder _self;
  final $Res Function(SummaryReminder) _then;

/// Create a copy of Reminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weekday = null,Object? minutes = null,}) {
  return _then(SummaryReminder(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
