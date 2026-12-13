// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitDraft implements DiagnosticableTreeMixin {

 String get name; String get iconKey; double get hue; String get shapeKey; Set<int> get weekdays; int get target; String get unit; int? get reminder;
/// Create a copy of HabitDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitDraftCopyWith<HabitDraft> get copyWith => _$HabitDraftCopyWithImpl<HabitDraft>(this as HabitDraft, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as HabitDraft;
  properties
    ..add(DiagnosticsProperty('type', 'HabitDraft'))
    ..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('iconKey', _this.iconKey))..add(DiagnosticsProperty('hue', _this.hue))..add(DiagnosticsProperty('shapeKey', _this.shapeKey))..add(DiagnosticsProperty('weekdays', _this.weekdays))..add(DiagnosticsProperty('target', _this.target))..add(DiagnosticsProperty('unit', _this.unit))..add(DiagnosticsProperty('reminder', _this.reminder));
}

@override
bool operator ==(Object other) {
  final _this = this as HabitDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.hue, _this.hue) || other.hue == _this.hue)&&(identical(other.shapeKey, _this.shapeKey) || other.shapeKey == _this.shapeKey)&&const DeepCollectionEquality().equals(other.weekdays, _this.weekdays)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.reminder, _this.reminder) || other.reminder == _this.reminder));
}


@override
int get hashCode {
  final _this = this as HabitDraft;
  return Object.hash(runtimeType,_this.name,_this.iconKey,_this.hue,_this.shapeKey,const DeepCollectionEquality().hash(_this.weekdays),_this.target,_this.unit,_this.reminder);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as HabitDraft;
  return 'HabitDraft(name: ${_this.name}, iconKey: ${_this.iconKey}, hue: ${_this.hue}, shapeKey: ${_this.shapeKey}, weekdays: ${_this.weekdays}, target: ${_this.target}, unit: ${_this.unit}, reminder: ${_this.reminder})';
}


}

/// @nodoc
abstract mixin class $HabitDraftCopyWith<$Res>  {
  factory $HabitDraftCopyWith(HabitDraft value, $Res Function(HabitDraft) _then) = _$HabitDraftCopyWithImpl;
@useResult
$Res call({
 String name, String iconKey, double hue, String shapeKey, Set<int> weekdays, int target, String unit, int? reminder
});




}
/// @nodoc
class _$HabitDraftCopyWithImpl<$Res>
    implements $HabitDraftCopyWith<$Res> {
  _$HabitDraftCopyWithImpl(this._self, this._then);

  final HabitDraft _self;
  final $Res Function(HabitDraft) _then;

/// Create a copy of HabitDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? iconKey = null,Object? hue = null,Object? shapeKey = null,Object? weekdays = null,Object? target = null,Object? unit = null,Object? reminder = freezed,}) {
  return _then(HabitDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,hue: null == hue ? _self.hue : hue // ignore: cast_nullable_to_non_nullable
as double,shapeKey: null == shapeKey ? _self.shapeKey : shapeKey // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as Set<int>,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,reminder: freezed == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitDraft].
extension HabitDraftPatterns on HabitDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitDraft value)  $default,){
final _that = this;
switch (_that) {
case _HabitDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitDraft value)?  $default,){
final _that = this;
switch (_that) {
case _HabitDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  int target,  String unit,  int? reminder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitDraft() when $default != null:
return $default(_that.name,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.target,_that.unit,_that.reminder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  int target,  String unit,  int? reminder)  $default,) {final _that = this;
switch (_that) {
case _HabitDraft():
return $default(_that.name,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.target,_that.unit,_that.reminder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String iconKey,  double hue,  String shapeKey,  Set<int> weekdays,  int target,  String unit,  int? reminder)?  $default,) {final _that = this;
switch (_that) {
case _HabitDraft() when $default != null:
return $default(_that.name,_that.iconKey,_that.hue,_that.shapeKey,_that.weekdays,_that.target,_that.unit,_that.reminder);case _:
  return null;

}
}

}

/// @nodoc


class _HabitDraft extends HabitDraft with DiagnosticableTreeMixin {
  const _HabitDraft({this.name = '', this.iconKey = 'water', this.hue = 25, this.shapeKey = 'cookie9',  Set<int> weekdays = const <int>{1, 2, 3, 4, 5, 6, 7}, this.target = 1, this.unit = '', this.reminder}): _weekdays = weekdays,super._();
  

@override@JsonKey() final  String name;
@override@JsonKey() final  String iconKey;
@override@JsonKey() final  double hue;
@override@JsonKey() final  String shapeKey;
 final  Set<int> _weekdays;
@override@JsonKey() Set<int> get weekdays {
  if (_weekdays is EqualUnmodifiableSetView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weekdays);
}

@override@JsonKey() final  int target;
@override@JsonKey() final  String unit;
@override final  int? reminder;

/// Create a copy of HabitDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitDraftCopyWith<_HabitDraft> get copyWith => __$HabitDraftCopyWithImpl<_HabitDraft>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'HabitDraft'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('iconKey', iconKey))..add(DiagnosticsProperty('hue', hue))..add(DiagnosticsProperty('shapeKey', shapeKey))..add(DiagnosticsProperty('weekdays', weekdays))..add(DiagnosticsProperty('target', target))..add(DiagnosticsProperty('unit', unit))..add(DiagnosticsProperty('reminder', reminder));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.hue, hue) || other.hue == hue)&&(identical(other.shapeKey, shapeKey) || other.shapeKey == shapeKey)&&const DeepCollectionEquality().equals(other.weekdays, _weekdays)&&(identical(other.target, target) || other.target == target)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.reminder, reminder) || other.reminder == reminder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,iconKey,hue,shapeKey,const DeepCollectionEquality().hash(_weekdays),target,unit,reminder);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'HabitDraft(name: $name, iconKey: $iconKey, hue: $hue, shapeKey: $shapeKey, weekdays: $weekdays, target: $target, unit: $unit, reminder: $reminder)';
}


}

/// @nodoc
abstract mixin class _$HabitDraftCopyWith<$Res> implements $HabitDraftCopyWith<$Res> {
  factory _$HabitDraftCopyWith(_HabitDraft value, $Res Function(_HabitDraft) _then) = __$HabitDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String iconKey, double hue, String shapeKey, Set<int> weekdays, int target, String unit, int? reminder
});




}
/// @nodoc
class __$HabitDraftCopyWithImpl<$Res>
    implements _$HabitDraftCopyWith<$Res> {
  __$HabitDraftCopyWithImpl(this._self, this._then);

  final _HabitDraft _self;
  final $Res Function(_HabitDraft) _then;

/// Create a copy of HabitDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? iconKey = null,Object? hue = null,Object? shapeKey = null,Object? weekdays = null,Object? target = null,Object? unit = null,Object? reminder = freezed,}) {
  return _then(_HabitDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,hue: null == hue ? _self.hue : hue // ignore: cast_nullable_to_non_nullable
as double,shapeKey: null == shapeKey ? _self.shapeKey : shapeKey // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as Set<int>,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,reminder: freezed == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
