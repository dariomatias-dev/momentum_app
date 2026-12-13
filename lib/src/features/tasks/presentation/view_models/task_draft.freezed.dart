// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskDraft implements DiagnosticableTreeMixin {

 String get title; String get notes; Priority get priority; TaskCategory get category; DateTime? get due; int? get time; Recurrence? get recurrence; bool get remind; List<Subtask> get subtasks;
/// Create a copy of TaskDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDraftCopyWith<TaskDraft> get copyWith => _$TaskDraftCopyWithImpl<TaskDraft>(this as TaskDraft, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TaskDraft;
  properties
    ..add(DiagnosticsProperty('type', 'TaskDraft'))
    ..add(DiagnosticsProperty('title', _this.title))..add(DiagnosticsProperty('notes', _this.notes))..add(DiagnosticsProperty('priority', _this.priority))..add(DiagnosticsProperty('category', _this.category))..add(DiagnosticsProperty('due', _this.due))..add(DiagnosticsProperty('time', _this.time))..add(DiagnosticsProperty('recurrence', _this.recurrence))..add(DiagnosticsProperty('remind', _this.remind))..add(DiagnosticsProperty('subtasks', _this.subtasks));
}

@override
bool operator ==(Object other) {
  final _this = this as TaskDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDraft&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.due, _this.due) || other.due == _this.due)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.recurrence, _this.recurrence) || other.recurrence == _this.recurrence)&&(identical(other.remind, _this.remind) || other.remind == _this.remind)&&const DeepCollectionEquality().equals(other.subtasks, _this.subtasks));
}


@override
int get hashCode {
  final _this = this as TaskDraft;
  return Object.hash(runtimeType,_this.title,_this.notes,_this.priority,_this.category,_this.due,_this.time,_this.recurrence,_this.remind,const DeepCollectionEquality().hash(_this.subtasks));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TaskDraft;
  return 'TaskDraft(title: ${_this.title}, notes: ${_this.notes}, priority: ${_this.priority}, category: ${_this.category}, due: ${_this.due}, time: ${_this.time}, recurrence: ${_this.recurrence}, remind: ${_this.remind}, subtasks: ${_this.subtasks})';
}


}

/// @nodoc
abstract mixin class $TaskDraftCopyWith<$Res>  {
  factory $TaskDraftCopyWith(TaskDraft value, $Res Function(TaskDraft) _then) = _$TaskDraftCopyWithImpl;
@useResult
$Res call({
 String title, String notes, Priority priority, TaskCategory category, DateTime? due, int? time, Recurrence? recurrence, bool remind, List<Subtask> subtasks
});


$RecurrenceCopyWith<$Res>? get recurrence;

}
/// @nodoc
class _$TaskDraftCopyWithImpl<$Res>
    implements $TaskDraftCopyWith<$Res> {
  _$TaskDraftCopyWithImpl(this._self, this._then);

  final TaskDraft _self;
  final $Res Function(TaskDraft) _then;

/// Create a copy of TaskDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? notes = null,Object? priority = null,Object? category = null,Object? due = freezed,Object? time = freezed,Object? recurrence = freezed,Object? remind = null,Object? subtasks = null,}) {
  return _then(TaskDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as Priority,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int?,recurrence: freezed == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence?,remind: null == remind ? _self.remind : remind // ignore: cast_nullable_to_non_nullable
as bool,subtasks: null == subtasks ? _self.subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<Subtask>,
  ));
}
/// Create a copy of TaskDraft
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


/// Adds pattern-matching-related methods to [TaskDraft].
extension TaskDraftPatterns on TaskDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskDraft value)  $default,){
final _that = this;
switch (_that) {
case _TaskDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TaskDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  bool remind,  List<Subtask> subtasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskDraft() when $default != null:
return $default(_that.title,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.remind,_that.subtasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  bool remind,  List<Subtask> subtasks)  $default,) {final _that = this;
switch (_that) {
case _TaskDraft():
return $default(_that.title,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.remind,_that.subtasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String notes,  Priority priority,  TaskCategory category,  DateTime? due,  int? time,  Recurrence? recurrence,  bool remind,  List<Subtask> subtasks)?  $default,) {final _that = this;
switch (_that) {
case _TaskDraft() when $default != null:
return $default(_that.title,_that.notes,_that.priority,_that.category,_that.due,_that.time,_that.recurrence,_that.remind,_that.subtasks);case _:
  return null;

}
}

}

/// @nodoc


class _TaskDraft extends TaskDraft with DiagnosticableTreeMixin {
  const _TaskDraft({this.title = '', this.notes = '', this.priority = Priority.medium, this.category = TaskCategory.personal, this.due, this.time, this.recurrence, this.remind = false,  List<Subtask> subtasks = const <Subtask>[]}): _subtasks = subtasks,super._();
  

@override@JsonKey() final  String title;
@override@JsonKey() final  String notes;
@override@JsonKey() final  Priority priority;
@override@JsonKey() final  TaskCategory category;
@override final  DateTime? due;
@override final  int? time;
@override final  Recurrence? recurrence;
@override@JsonKey() final  bool remind;
 final  List<Subtask> _subtasks;
@override@JsonKey() List<Subtask> get subtasks {
  if (_subtasks is EqualUnmodifiableListView) return _subtasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subtasks);
}


/// Create a copy of TaskDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDraftCopyWith<_TaskDraft> get copyWith => __$TaskDraftCopyWithImpl<_TaskDraft>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskDraft'))
    ..add(DiagnosticsProperty('title', title))..add(DiagnosticsProperty('notes', notes))..add(DiagnosticsProperty('priority', priority))..add(DiagnosticsProperty('category', category))..add(DiagnosticsProperty('due', due))..add(DiagnosticsProperty('time', time))..add(DiagnosticsProperty('recurrence', recurrence))..add(DiagnosticsProperty('remind', remind))..add(DiagnosticsProperty('subtasks', subtasks));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDraft&&(identical(other.title, title) || other.title == title)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.category, category) || other.category == category)&&(identical(other.due, due) || other.due == due)&&(identical(other.time, time) || other.time == time)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.remind, remind) || other.remind == remind)&&const DeepCollectionEquality().equals(other.subtasks, _subtasks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,notes,priority,category,due,time,recurrence,remind,const DeepCollectionEquality().hash(_subtasks));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskDraft(title: $title, notes: $notes, priority: $priority, category: $category, due: $due, time: $time, recurrence: $recurrence, remind: $remind, subtasks: $subtasks)';
}


}

/// @nodoc
abstract mixin class _$TaskDraftCopyWith<$Res> implements $TaskDraftCopyWith<$Res> {
  factory _$TaskDraftCopyWith(_TaskDraft value, $Res Function(_TaskDraft) _then) = __$TaskDraftCopyWithImpl;
@override @useResult
$Res call({
 String title, String notes, Priority priority, TaskCategory category, DateTime? due, int? time, Recurrence? recurrence, bool remind, List<Subtask> subtasks
});


@override $RecurrenceCopyWith<$Res>? get recurrence;

}
/// @nodoc
class __$TaskDraftCopyWithImpl<$Res>
    implements _$TaskDraftCopyWith<$Res> {
  __$TaskDraftCopyWithImpl(this._self, this._then);

  final _TaskDraft _self;
  final $Res Function(_TaskDraft) _then;

/// Create a copy of TaskDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? notes = null,Object? priority = null,Object? category = null,Object? due = freezed,Object? time = freezed,Object? recurrence = freezed,Object? remind = null,Object? subtasks = null,}) {
  return _then(_TaskDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as Priority,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as int?,recurrence: freezed == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence?,remind: null == remind ? _self.remind : remind // ignore: cast_nullable_to_non_nullable
as bool,subtasks: null == subtasks ? _self._subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<Subtask>,
  ));
}

/// Create a copy of TaskDraft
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
