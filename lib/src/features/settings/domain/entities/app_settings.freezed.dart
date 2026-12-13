// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppSettings {

 ThemePreference get themeMode; SeedPalette get seed; PaletteStyle get paletteStyle;/// Whether the colors of the system replace [seed].
 bool get useDynamicColor; bool get reduceMotion; bool get haptics; bool get notifications; bool get weeklySummary;/// Ids of the achievements already celebrated.
 Set<String> get seenAchievements;/// Date key of the week summary the user closed.
 String? get dismissedSummary;/// Date key of the day the plan suggestion was closed.
 String? get dismissedPlan;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&(identical(other.paletteStyle, _this.paletteStyle) || other.paletteStyle == _this.paletteStyle)&&(identical(other.useDynamicColor, _this.useDynamicColor) || other.useDynamicColor == _this.useDynamicColor)&&(identical(other.reduceMotion, _this.reduceMotion) || other.reduceMotion == _this.reduceMotion)&&(identical(other.haptics, _this.haptics) || other.haptics == _this.haptics)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications)&&(identical(other.weeklySummary, _this.weeklySummary) || other.weeklySummary == _this.weeklySummary)&&const DeepCollectionEquality().equals(other.seenAchievements, _this.seenAchievements)&&(identical(other.dismissedSummary, _this.dismissedSummary) || other.dismissedSummary == _this.dismissedSummary)&&(identical(other.dismissedPlan, _this.dismissedPlan) || other.dismissedPlan == _this.dismissedPlan));
}


@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.themeMode,_this.seed,_this.paletteStyle,_this.useDynamicColor,_this.reduceMotion,_this.haptics,_this.notifications,_this.weeklySummary,const DeepCollectionEquality().hash(_this.seenAchievements),_this.dismissedSummary,_this.dismissedPlan);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(themeMode: ${_this.themeMode}, seed: ${_this.seed}, paletteStyle: ${_this.paletteStyle}, useDynamicColor: ${_this.useDynamicColor}, reduceMotion: ${_this.reduceMotion}, haptics: ${_this.haptics}, notifications: ${_this.notifications}, weeklySummary: ${_this.weeklySummary}, seenAchievements: ${_this.seenAchievements}, dismissedSummary: ${_this.dismissedSummary}, dismissedPlan: ${_this.dismissedPlan})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 ThemePreference themeMode, SeedPalette seed, PaletteStyle paletteStyle, bool useDynamicColor, bool reduceMotion, bool haptics, bool notifications, bool weeklySummary, Set<String> seenAchievements, String? dismissedSummary, String? dismissedPlan
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? seed = null,Object? paletteStyle = null,Object? useDynamicColor = null,Object? reduceMotion = null,Object? haptics = null,Object? notifications = null,Object? weeklySummary = null,Object? seenAchievements = null,Object? dismissedSummary = freezed,Object? dismissedPlan = freezed,}) {
  return _then(AppSettings(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemePreference,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as SeedPalette,paletteStyle: null == paletteStyle ? _self.paletteStyle : paletteStyle // ignore: cast_nullable_to_non_nullable
as PaletteStyle,useDynamicColor: null == useDynamicColor ? _self.useDynamicColor : useDynamicColor // ignore: cast_nullable_to_non_nullable
as bool,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as bool,weeklySummary: null == weeklySummary ? _self.weeklySummary : weeklySummary // ignore: cast_nullable_to_non_nullable
as bool,seenAchievements: null == seenAchievements ? _self.seenAchievements : seenAchievements // ignore: cast_nullable_to_non_nullable
as Set<String>,dismissedSummary: freezed == dismissedSummary ? _self.dismissedSummary : dismissedSummary // ignore: cast_nullable_to_non_nullable
as String?,dismissedPlan: freezed == dismissedPlan ? _self.dismissedPlan : dismissedPlan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThemePreference themeMode,  SeedPalette seed,  PaletteStyle paletteStyle,  bool useDynamicColor,  bool reduceMotion,  bool haptics,  bool notifications,  bool weeklySummary,  Set<String> seenAchievements,  String? dismissedSummary,  String? dismissedPlan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.themeMode,_that.seed,_that.paletteStyle,_that.useDynamicColor,_that.reduceMotion,_that.haptics,_that.notifications,_that.weeklySummary,_that.seenAchievements,_that.dismissedSummary,_that.dismissedPlan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThemePreference themeMode,  SeedPalette seed,  PaletteStyle paletteStyle,  bool useDynamicColor,  bool reduceMotion,  bool haptics,  bool notifications,  bool weeklySummary,  Set<String> seenAchievements,  String? dismissedSummary,  String? dismissedPlan)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.themeMode,_that.seed,_that.paletteStyle,_that.useDynamicColor,_that.reduceMotion,_that.haptics,_that.notifications,_that.weeklySummary,_that.seenAchievements,_that.dismissedSummary,_that.dismissedPlan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThemePreference themeMode,  SeedPalette seed,  PaletteStyle paletteStyle,  bool useDynamicColor,  bool reduceMotion,  bool haptics,  bool notifications,  bool weeklySummary,  Set<String> seenAchievements,  String? dismissedSummary,  String? dismissedPlan)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.themeMode,_that.seed,_that.paletteStyle,_that.useDynamicColor,_that.reduceMotion,_that.haptics,_that.notifications,_that.weeklySummary,_that.seenAchievements,_that.dismissedSummary,_that.dismissedPlan);case _:
  return null;

}
}

}

/// @nodoc


class _AppSettings extends AppSettings {
  const _AppSettings({this.themeMode = ThemePreference.system, this.seed = SeedPalette.blue, this.paletteStyle = PaletteStyle.fidelity, this.useDynamicColor = false, this.reduceMotion = false, this.haptics = true, this.notifications = false, this.weeklySummary = true,  Set<String> seenAchievements = const <String>{}, this.dismissedSummary, this.dismissedPlan}): _seenAchievements = seenAchievements,super._();
  

@override@JsonKey() final  ThemePreference themeMode;
@override@JsonKey() final  SeedPalette seed;
@override@JsonKey() final  PaletteStyle paletteStyle;
/// Whether the colors of the system replace [seed].
@override@JsonKey() final  bool useDynamicColor;
@override@JsonKey() final  bool reduceMotion;
@override@JsonKey() final  bool haptics;
@override@JsonKey() final  bool notifications;
@override@JsonKey() final  bool weeklySummary;
/// Ids of the achievements already celebrated.
 final  Set<String> _seenAchievements;
/// Ids of the achievements already celebrated.
@override@JsonKey() Set<String> get seenAchievements {
  if (_seenAchievements is EqualUnmodifiableSetView) return _seenAchievements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_seenAchievements);
}

/// Date key of the week summary the user closed.
@override final  String? dismissedSummary;
/// Date key of the day the plan suggestion was closed.
@override final  String? dismissedPlan;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.paletteStyle, paletteStyle) || other.paletteStyle == paletteStyle)&&(identical(other.useDynamicColor, useDynamicColor) || other.useDynamicColor == useDynamicColor)&&(identical(other.reduceMotion, reduceMotion) || other.reduceMotion == reduceMotion)&&(identical(other.haptics, haptics) || other.haptics == haptics)&&(identical(other.notifications, notifications) || other.notifications == notifications)&&(identical(other.weeklySummary, weeklySummary) || other.weeklySummary == weeklySummary)&&const DeepCollectionEquality().equals(other.seenAchievements, _seenAchievements)&&(identical(other.dismissedSummary, dismissedSummary) || other.dismissedSummary == dismissedSummary)&&(identical(other.dismissedPlan, dismissedPlan) || other.dismissedPlan == dismissedPlan));
}


@override
int get hashCode {
    return Object.hash(runtimeType,themeMode,seed,paletteStyle,useDynamicColor,reduceMotion,haptics,notifications,weeklySummary,const DeepCollectionEquality().hash(_seenAchievements),dismissedSummary,dismissedPlan);
}

@override
String toString() {
    return 'AppSettings(themeMode: $themeMode, seed: $seed, paletteStyle: $paletteStyle, useDynamicColor: $useDynamicColor, reduceMotion: $reduceMotion, haptics: $haptics, notifications: $notifications, weeklySummary: $weeklySummary, seenAchievements: $seenAchievements, dismissedSummary: $dismissedSummary, dismissedPlan: $dismissedPlan)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 ThemePreference themeMode, SeedPalette seed, PaletteStyle paletteStyle, bool useDynamicColor, bool reduceMotion, bool haptics, bool notifications, bool weeklySummary, Set<String> seenAchievements, String? dismissedSummary, String? dismissedPlan
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? seed = null,Object? paletteStyle = null,Object? useDynamicColor = null,Object? reduceMotion = null,Object? haptics = null,Object? notifications = null,Object? weeklySummary = null,Object? seenAchievements = null,Object? dismissedSummary = freezed,Object? dismissedPlan = freezed,}) {
  return _then(_AppSettings(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemePreference,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as SeedPalette,paletteStyle: null == paletteStyle ? _self.paletteStyle : paletteStyle // ignore: cast_nullable_to_non_nullable
as PaletteStyle,useDynamicColor: null == useDynamicColor ? _self.useDynamicColor : useDynamicColor // ignore: cast_nullable_to_non_nullable
as bool,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as bool,weeklySummary: null == weeklySummary ? _self.weeklySummary : weeklySummary // ignore: cast_nullable_to_non_nullable
as bool,seenAchievements: null == seenAchievements ? _self._seenAchievements : seenAchievements // ignore: cast_nullable_to_non_nullable
as Set<String>,dismissedSummary: freezed == dismissedSummary ? _self.dismissedSummary : dismissedSummary // ignore: cast_nullable_to_non_nullable
as String?,dismissedPlan: freezed == dismissedPlan ? _self.dismissedPlan : dismissedPlan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
