// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Habit {

 String get id; String get name; DateTime get createdAt; String get iconKey; double get hue; String get shapeKey;/// From [DateTime.monday] to [DateTime.sunday].
 Set<int> get weekdays;/// Days on which the target was reached.
 Set<String> get completions;/// Times a day it takes to complete.
 int get target;/// What a counter counts, such as glasses.
 String get unit;/// Count of the days started but not completed.
 Map<String, int> get progress;/// Days taken off.
 Set<String> get skips;/// Time to be reminded, in minutes after midnight.
 int? get reminder;
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCopyWith<Habit> get copyWith => _$HabitCopyWithImpl<Habit>(this as Habit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Habit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Habit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.hue, _this.hue) || other.hue == _this.hue)&&(identical(other.shapeKey, _this.shapeKey) || other.shapeKey == _this.shapeKey)&&const DeepCollectionEquality().equals(other.weekdays, _this.weekdays)&&const DeepCollectionEquality().equals(other.completions, _this.completions)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&const DeepCollectionEquality().equals(other.progress, _this.progress)&&const DeepCollectionEquality().equals(other.skips, _this.skips)&&(identical(other.reminder, _this.reminder) || other.reminder == _this.reminder));
}


@override
int get hashCode {
  final _this = this as Habit;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.iconKey,_this.hue,_this.shapeKey,const DeepCollectionEquality().hash(_this.weekdays),const DeepCollectionEquality().hash(_this.completions),_this.target,_this.unit,const DeepCollectionEquality().hash(_this.progress),const DeepCollectionEquality().hash(_this.skips),_this.reminder);
}

@override
String toString() {
  final _this = this as Habit;
  return 'Habit(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, iconKey: ${_this.iconKey}, hue: ${_this.hue}, shapeKey: ${_this.shapeKey}, weekdays: ${_this.weekdays}, completions: ${_this.completions}, target: ${_this.target}, unit: ${_this.unit}, progress: ${_this.progress}, skips: ${_this.skips}, reminder: ${_this.reminder})';
}


}

/// @nodoc
abstract mixin class $HabitCopyWith<$Res>  {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) _then) = _$HabitCopyWithImpl;
@useResult
$Res call({
 String id, String name, DateTime createdAt, String iconKey, double hue, String shapeKey, Set<int> weekdays, Set<String> completions, int target, String unit, Map<String, int> progress, Set<String> skips, int? reminder
});




}
/// @nodoc
class _$HabitCopyWithImpl<$Res>
    implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._self, this._then);

  final Habit _self;
  final $Res Function(Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? iconKey = null,Object? hue = null,Object? shapeKey = null,Object? weekdays = null,Object? completions = null,Object? target = null,Object? unit = null,Object? progress = null,Object? skips = null,Object? reminder = freezed,}) {
  return _then(Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,hue: null == hue ? _self.hue : hue // ignore: cast_nullable_to_non_nullable
as double,shapeKey: null == shapeKey ? _self.shapeKey : shapeKey // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as Set<int>,completions: null == completions ? _self.completions : completions // ignore: cast_nullable_to_non_nullable
as Set<String>,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Map<String, int>,skips: null == skips ? _self.skips : skips // ignore: cast_nullable_to_non_nullable
as Set<String>,reminder: freezed == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Habit].
extension HabitPatterns on Habit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Habit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Habit value)  $default,){
final _that = this;
switch (_that) {
case _Habit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Habit value)?  $default,){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  Set<String> completions,  int target,  String unit,  Map<String, int> progress,  Set<String> skips,  int? reminder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.completions,_that.target,_that.unit,_that.progress,_that.skips,_that.reminder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  Set<String> completions,  int target,  String unit,  Map<String, int> progress,  Set<String> skips,  int? reminder)  $default,) {final _that = this;
switch (_that) {
case _Habit():
return $default(_that.id,_that.name,_that.createdAt,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.completions,_that.target,_that.unit,_that.progress,_that.skips,_that.reminder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime createdAt,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  Set<String> completions,  int target,  String unit,  Map<String, int> progress,  Set<String> skips,  int? reminder)?  $default,) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.completions,_that.target,_that.unit,_that.progress,_that.skips,_that.reminder);case _:
  return null;

}
}

}

/// @nodoc


class _Habit extends Habit {
  const _Habit({required this.id, required this.name, required this.createdAt, this.iconKey = 'star', this.hue = 255, this.shapeKey = 'cookie9',  Set<int> weekdays = const <int>{1, 2, 3, 4, 5, 6, 7},  Set<String> completions = const <String>{}, this.target = 1, this.unit = '',  Map<String, int> progress = const <String, int>{},  Set<String> skips = const <String>{}, this.reminder}): _weekdays = weekdays,_completions = completions,_progress = progress,_skips = skips,super._();
  

@override final  String id;
@override final  String name;
@override final  DateTime createdAt;
@override@JsonKey() final  String iconKey;
@override@JsonKey() final  double hue;
@override@JsonKey() final  String shapeKey;
/// From [DateTime.monday] to [DateTime.sunday].
 final  Set<int> _weekdays;
/// From [DateTime.monday] to [DateTime.sunday].
@override@JsonKey() Set<int> get weekdays {
  if (_weekdays is EqualUnmodifiableSetView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weekdays);
}

/// Days on which the target was reached.
 final  Set<String> _completions;
/// Days on which the target was reached.
@override@JsonKey() Set<String> get completions {
  if (_completions is EqualUnmodifiableSetView) return _completions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_completions);
}

/// Times a day it takes to complete.
@override@JsonKey() final  int target;
/// What a counter counts, such as glasses.
@override@JsonKey() final  String unit;
/// Count of the days started but not completed.
 final  Map<String, int> _progress;
/// Count of the days started but not completed.
@override@JsonKey() Map<String, int> get progress {
  if (_progress is EqualUnmodifiableMapView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_progress);
}

/// Days taken off.
 final  Set<String> _skips;
/// Days taken off.
@override@JsonKey() Set<String> get skips {
  if (_skips is EqualUnmodifiableSetView) return _skips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_skips);
}

/// Time to be reminded, in minutes after midnight.
@override final  int? reminder;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCopyWith<_Habit> get copyWith => __$HabitCopyWithImpl<_Habit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Habit&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.hue, hue) || other.hue == hue)&&(identical(other.shapeKey, shapeKey) || other.shapeKey == shapeKey)&&const DeepCollectionEquality().equals(other.weekdays, _weekdays)&&const DeepCollectionEquality().equals(other.completions, _completions)&&(identical(other.target, target) || other.target == target)&&(identical(other.unit, unit) || other.unit == unit)&&const DeepCollectionEquality().equals(other.progress, _progress)&&const DeepCollectionEquality().equals(other.skips, _skips)&&(identical(other.reminder, reminder) || other.reminder == reminder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,iconKey,hue,shapeKey,const DeepCollectionEquality().hash(_weekdays),const DeepCollectionEquality().hash(_completions),target,unit,const DeepCollectionEquality().hash(_progress),const DeepCollectionEquality().hash(_skips),reminder);
}

@override
String toString() {
    return 'Habit(id: $id, name: $name, createdAt: $createdAt, iconKey: $iconKey, hue: $hue, shapeKey: $shapeKey, weekdays: $weekdays, completions: $completions, target: $target, unit: $unit, progress: $progress, skips: $skips, reminder: $reminder)';
}


}

/// @nodoc
abstract mixin class _$HabitCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$HabitCopyWith(_Habit value, $Res Function(_Habit) _then) = __$HabitCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DateTime createdAt, String iconKey, double hue, String shapeKey, Set<int> weekdays, Set<String> completions, int target, String unit, Map<String, int> progress, Set<String> skips, int? reminder
});




}
/// @nodoc
class __$HabitCopyWithImpl<$Res>
    implements _$HabitCopyWith<$Res> {
  __$HabitCopyWithImpl(this._self, this._then);

  final _Habit _self;
  final $Res Function(_Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? iconKey = null,Object? hue = null,Object? shapeKey = null,Object? weekdays = null,Object? completions = null,Object? target = null,Object? unit = null,Object? progress = null,Object? skips = null,Object? reminder = freezed,}) {
  return _then(_Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,hue: null == hue ? _self.hue : hue // ignore: cast_nullable_to_non_nullable
as double,shapeKey: null == shapeKey ? _self.shapeKey : shapeKey // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as Set<int>,completions: null == completions ? _self._completions : completions // ignore: cast_nullable_to_non_nullable
as Set<String>,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as Map<String, int>,skips: null == skips ? _self._skips : skips // ignore: cast_nullable_to_non_nullable
as Set<String>,reminder: freezed == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
