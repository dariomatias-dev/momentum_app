// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Task {

 String get id; String get title; DateTime get createdAt; String get notes; Priority get priority; TaskCategory get category;/// Day it is due, at midnight.
 DateTime? get due;/// Time it is due, in minutes after midnight.
 int? get time; Recurrence? get recurrence;/// Shared by the occurrences of a recurring task.
 String? get seriesId; List<Subtask> get subtasks;/// Whether to notify about it.
 bool get remind;/// Place in the order chosen by hand.
 double? get position; DateTime? get completedAt;
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCopyWith<Task> get copyWith => _$TaskCopyWithImpl<Task>(this as Task, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Task;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Task&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.due, _this.due) || other.due == _this.due)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.recurrence, _this.recurrence) || other.recurrence == _this.recurrence)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&const DeepCollectionEquality().equals(other.subtasks, _this.subtasks)&&(identical(other.remind, _this.remind) || other.remind == _this.remind)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt));
}


@override
int get hashCode {
  final _this = this as Task;
  return Object.hash(runtimeType,_this.id,_this.title,_this.createdAt,_this.notes,_this.priority,_this.category,_this.due,_this.time,_this.recurrence,_this.seriesId,const DeepCollectionEquality().hash(_this.subtasks),_this.remind,_this.position,_this.completedAt);
}

@override
String toString() {
  final _this = this as Task;
  return 'Task(id: ${_this.id}, title: ${_this.title}, createdAt: ${_this.createdAt}, notes: ${_this.notes}, priority: ${_this.priority}, category: ${_this.category}, due: ${_this.due}, time: ${_this.time}, recurrence: ${_this.recurrence}, seriesId: ${_this.seriesId}, subtasks: ${_this.subtasks}, remind: ${_this.remind}, position: ${_this.position}, completedAt: ${_this.completedAt})';
}


}

/// @nodoc
abstract mixin class $TaskCopyWith<$Res>  {
  factory $TaskCopyWith(Task value, $Res Function(Task) _then) = _$TaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, DateTime createdAt, String notes, Priority priority, TaskCategory category, DateTime? due, int? time, Recurrence? recurrence, String? seriesId, List<Subtask> subtasks, bool remind, double? position, DateTime? completedAt
});


$RecurrenceCopyWith<$Res>? get recurrence;

}
/// @nodoc
class _$TaskCopyWithImpl<$Res>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._self, this._then);

  final Task _self;
  final $Res Function(Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? notes = null,Object? priority = null,Object? category = null,Object? due = freezed,Object? time = freezed,Object? recurrence = freezed,Object? seriesId = freezed,Object? subtasks = null,Object? remind = null,Object? position = freezed,Object? completedAt = freezed,}) {
  return _then(Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as Priority,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int?,recurrence: freezed == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,subtasks: null == subtasks ? _self.subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<Subtask>,remind: null == remind ? _self.remind : remind // ignore: cast_nullable_to_non_nullable
as bool,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurrenceCopyWith<$Res>? get recurrence {
    if (_self.recurrence == null) {
    return null;
  }

  return $RecurrenceCopyWith<$Res>(_self.recurrence!, (value) {
    return _then(_self.copyWith(recurrence: value));
  });
}
}


/// Adds pattern-matching-related methods to [Task].
extension TaskPatterns on Task {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Task value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Task value)  $default,){
final _that = this;
switch (_that) {
case _Task():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Task value)?  $default,){
final _that = this;
switch (_that) {
case _Task() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  DateTime createdAt,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  String? seriesId,  List<Subtask> subtasks,  bool remind,  double? position,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.seriesId,_that.subtasks,_that.remind,_that.position,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  DateTime createdAt,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  String? seriesId,  List<Subtask> subtasks,  bool remind,  double? position,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _Task():
return $default(_that.id,_that.title,_that.createdAt,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.seriesId,_that.subtasks,_that.remind,_that.position,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  DateTime createdAt,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  String? seriesId,  List<Subtask> subtasks,  bool remind,  double? position,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _Task() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.seriesId,_that.subtasks,_that.remind,_that.position,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Task extends Task {
  const _Task({required this.id, required this.title, required this.createdAt, this.notes = '', this.priority = Priority.medium, this.category = TaskCategory.personal, this.due, this.time, this.recurrence, this.seriesId,  List<Subtask> subtasks = const <Subtask>[], this.remind = false, this.position, this.completedAt}): _subtasks = subtasks,super._();
  

@override final  String id;
@override final  String title;
@override final  DateTime createdAt;
@override@JsonKey() final  String notes;
@override@JsonKey() final  Priority priority;
@override@JsonKey() final  TaskCategory category;
/// Day it is due, at midnight.
@override final  DateTime? due;
/// Time it is due, in minutes after midnight.
@override final  int? time;
@override final  Recurrence? recurrence;
/// Shared by the occurrences of a recurring task.
@override final  String? seriesId;
 final  List<Subtask> _subtasks;
@override@JsonKey() List<Subtask> get subtasks {
  if (_subtasks is EqualUnmodifiableListView) return _subtasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subtasks);
}

/// Whether to notify about it.
@override@JsonKey() final  bool remind;
/// Place in the order chosen by hand.
@override final  double? position;
@override final  DateTime? completedAt;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskCopyWith<_Task> get copyWith => __$TaskCopyWithImpl<_Task>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Task&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.category, category) || other.category == category)&&(identical(other.due, due) || other.due == due)&&(identical(other.time, time) || other.time == time)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&const DeepCollectionEquality().equals(other.subtasks, _subtasks)&&(identical(other.remind, remind) || other.remind == remind)&&(identical(other.position, position) || other.position == position)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,createdAt,notes,priority,category,due,time,recurrence,seriesId,const DeepCollectionEquality().hash(_subtasks),remind,position,completedAt);
}

@override
String toString() {
    return 'Task(id: $id, title: $title, createdAt: $createdAt, notes: $notes, priority: $priority, category: $category, due: $due, time: $time, recurrence: $recurrence, seriesId: $seriesId, subtasks: $subtasks, remind: $remind, position: $position, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$TaskCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$TaskCopyWith(_Task value, $Res Function(_Task) _then) = __$TaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, DateTime createdAt, String notes, Priority priority, TaskCategory category, DateTime? due, int? time, Recurrence? recurrence, String? seriesId, List<Subtask> subtasks, bool remind, double? position, DateTime? completedAt
});


@override $RecurrenceCopyWith<$Res>? get recurrence;

}
/// @nodoc
class __$TaskCopyWithImpl<$Res>
    implements _$TaskCopyWith<$Res> {
  __$TaskCopyWithImpl(this._self, this._then);

  final _Task _self;
  final $Res Function(_Task) _then;

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? notes = null,Object? priority = null,Object? category = null,Object? due = freezed,Object? time = freezed,Object? recurrence = freezed,Object? seriesId = freezed,Object? subtasks = null,Object? remind = null,Object? position = freezed,Object? completedAt = freezed,}) {
  return _then(_Task(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as Priority,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int?,recurrence: freezed == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as String?,subtasks: null == subtasks ? _self._subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<Subtask>,remind: null == remind ? _self.remind : remind // ignore: cast_nullable_to_non_nullable
as bool,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Task
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurrenceCopyWith<$Res>? get recurrence {
    if (_self.recurrence == null) {
    return null;
  }

  return $RecurrenceCopyWith<$Res>(_self.recurrence!, (value) {
    return _then(_self.copyWith(recurrence: value));
  });
}
}

// dart format on
