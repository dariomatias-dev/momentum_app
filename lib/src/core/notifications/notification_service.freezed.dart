// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationChannel {

 String get id; String get name; String get description;
/// Create a copy of NotificationChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationChannelCopyWith<NotificationChannel> get copyWith => _$NotificationChannelCopyWithImpl<NotificationChannel>(this as NotificationChannel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationChannel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationChannel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as NotificationChannel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as NotificationChannel;
  return 'NotificationChannel(id: ${_this.id}, name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $NotificationChannelCopyWith<$Res>  {
  factory $NotificationChannelCopyWith(NotificationChannel value, $Res Function(NotificationChannel) _then) = _$NotificationChannelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description
});




}
/// @nodoc
class _$NotificationChannelCopyWithImpl<$Res>
    implements $NotificationChannelCopyWith<$Res> {
  _$NotificationChannelCopyWithImpl(this._self, this._then);

  final NotificationChannel _self;
  final $Res Function(NotificationChannel) _then;

/// Create a copy of NotificationChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,}) {
  return _then(NotificationChannel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationChannel].
extension NotificationChannelPatterns on NotificationChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationChannel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationChannel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationChannel() when $default != null:
return $default(_that.id,_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description)  $default,) {final _that = this;
switch (_that) {
case _NotificationChannel():
return $default(_that.id,_that.name,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description)?  $default,) {final _that = this;
switch (_that) {
case _NotificationChannel() when $default != null:
return $default(_that.id,_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationChannel implements NotificationChannel {
  const _NotificationChannel({required this.id, required this.name, required this.description});
  

@override final  String id;
@override final  String name;
@override final  String description;

/// Create a copy of NotificationChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationChannelCopyWith<_NotificationChannel> get copyWith => __$NotificationChannelCopyWithImpl<_NotificationChannel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description);
}

@override
String toString() {
    return 'NotificationChannel(id: $id, name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$NotificationChannelCopyWith<$Res> implements $NotificationChannelCopyWith<$Res> {
  factory _$NotificationChannelCopyWith(_NotificationChannel value, $Res Function(_NotificationChannel) _then) = __$NotificationChannelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description
});




}
/// @nodoc
class __$NotificationChannelCopyWithImpl<$Res>
    implements _$NotificationChannelCopyWith<$Res> {
  __$NotificationChannelCopyWithImpl(this._self, this._then);

  final _NotificationChannel _self;
  final $Res Function(_NotificationChannel) _then;

/// Create a copy of NotificationChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,}) {
  return _then(_NotificationChannel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$NotificationRequest {

 NotificationPayload get payload; String get title; String get body; NotificationChannel get channel;
/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationRequestCopyWith<NotificationRequest> get copyWith => _$NotificationRequestCopyWithImpl<NotificationRequest>(this as NotificationRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationRequest&&(identical(other.payload, _this.payload) || other.payload == _this.payload)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.channel, _this.channel) || other.channel == _this.channel));
}


@override
int get hashCode {
  final _this = this as NotificationRequest;
  return Object.hash(runtimeType,_this.payload,_this.title,_this.body,_this.channel);
}

@override
String toString() {
  final _this = this as NotificationRequest;
  return 'NotificationRequest(payload: ${_this.payload}, title: ${_this.title}, body: ${_this.body}, channel: ${_this.channel})';
}


}

/// @nodoc
abstract mixin class $NotificationRequestCopyWith<$Res>  {
  factory $NotificationRequestCopyWith(NotificationRequest value, $Res Function(NotificationRequest) _then) = _$NotificationRequestCopyWithImpl;
@useResult
$Res call({
 NotificationPayload payload, String title, String body, NotificationChannel channel
});


$NotificationPayloadCopyWith<$Res> get payload;$NotificationChannelCopyWith<$Res> get channel;

}
/// @nodoc
class _$NotificationRequestCopyWithImpl<$Res>
    implements $NotificationRequestCopyWith<$Res> {
  _$NotificationRequestCopyWithImpl(this._self, this._then);

  final NotificationRequest _self;
  final $Res Function(NotificationRequest) _then;

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payload = null,Object? title = null,Object? body = null,Object? channel = null,}) {
  return _then(_self.copyWith(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as NotificationPayload,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as NotificationChannel,
  ));
}
/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<$Res> get payload {
  
  return $NotificationPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationChannelCopyWith<$Res> get channel {
  
  return $NotificationChannelCopyWith<$Res>(_self.channel, (value) {
    return _then(_self.copyWith(channel: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationRequest].
extension NotificationRequestPatterns on NotificationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OnceNotification value)?  once,TResult Function( WeeklyNotification value)?  weekly,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OnceNotification() when once != null:
return once(_that);case WeeklyNotification() when weekly != null:
return weekly(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OnceNotification value)  once,required TResult Function( WeeklyNotification value)  weekly,}){
final _that = this;
switch (_that) {
case OnceNotification():
return once(_that);case WeeklyNotification():
return weekly(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OnceNotification value)?  once,TResult? Function( WeeklyNotification value)?  weekly,}){
final _that = this;
switch (_that) {
case OnceNotification() when once != null:
return once(_that);case WeeklyNotification() when weekly != null:
return weekly(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  DateTime at)?  once,TResult Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  int weekday,  int minutes)?  weekly,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OnceNotification() when once != null:
return once(_that.payload,_that.title,_that.body,_that.channel,_that.at);case WeeklyNotification() when weekly != null:
return weekly(_that.payload,_that.title,_that.body,_that.channel,_that.weekday,_that.minutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  DateTime at)  once,required TResult Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  int weekday,  int minutes)  weekly,}) {final _that = this;
switch (_that) {
case OnceNotification():
return once(_that.payload,_that.title,_that.body,_that.channel,_that.at);case WeeklyNotification():
return weekly(_that.payload,_that.title,_that.body,_that.channel,_that.weekday,_that.minutes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  DateTime at)?  once,TResult? Function( NotificationPayload payload,  String title,  String body,  NotificationChannel channel,  int weekday,  int minutes)?  weekly,}) {final _that = this;
switch (_that) {
case OnceNotification() when once != null:
return once(_that.payload,_that.title,_that.body,_that.channel,_that.at);case WeeklyNotification() when weekly != null:
return weekly(_that.payload,_that.title,_that.body,_that.channel,_that.weekday,_that.minutes);case _:
  return null;

}
}

}

/// @nodoc


class OnceNotification implements NotificationRequest {
  const OnceNotification({required this.payload, required this.title, required this.body, required this.channel, required this.at});
  

@override final  NotificationPayload payload;
@override final  String title;
@override final  String body;
@override final  NotificationChannel channel;
 final  DateTime at;

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnceNotificationCopyWith<OnceNotification> get copyWith => _$OnceNotificationCopyWithImpl<OnceNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OnceNotification&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,payload,title,body,channel,at);
}

@override
String toString() {
    return 'NotificationRequest.once(payload: $payload, title: $title, body: $body, channel: $channel, at: $at)';
}


}

/// @nodoc
abstract mixin class $OnceNotificationCopyWith<$Res> implements $NotificationRequestCopyWith<$Res> {
  factory $OnceNotificationCopyWith(OnceNotification value, $Res Function(OnceNotification) _then) = _$OnceNotificationCopyWithImpl;
@override @useResult
$Res call({
 NotificationPayload payload, String title, String body, NotificationChannel channel, DateTime at
});


@override $NotificationPayloadCopyWith<$Res> get payload;@override $NotificationChannelCopyWith<$Res> get channel;

}
/// @nodoc
class _$OnceNotificationCopyWithImpl<$Res>
    implements $OnceNotificationCopyWith<$Res> {
  _$OnceNotificationCopyWithImpl(this._self, this._then);

  final OnceNotification _self;
  final $Res Function(OnceNotification) _then;

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payload = null,Object? title = null,Object? body = null,Object? channel = null,Object? at = null,}) {
  return _then(OnceNotification(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as NotificationPayload,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as NotificationChannel,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<$Res> get payload {
  
  return $NotificationPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationChannelCopyWith<$Res> get channel {
  
  return $NotificationChannelCopyWith<$Res>(_self.channel, (value) {
    return _then(_self.copyWith(channel: value));
  });
}
}

/// @nodoc


class WeeklyNotification implements NotificationRequest {
  const WeeklyNotification({required this.payload, required this.title, required this.body, required this.channel, required this.weekday, required this.minutes});
  

@override final  NotificationPayload payload;
@override final  String title;
@override final  String body;
@override final  NotificationChannel channel;
 final  int weekday;
 final  int minutes;

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyNotificationCopyWith<WeeklyNotification> get copyWith => _$WeeklyNotificationCopyWithImpl<WeeklyNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyNotification&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,payload,title,body,channel,weekday,minutes);
}

@override
String toString() {
    return 'NotificationRequest.weekly(payload: $payload, title: $title, body: $body, channel: $channel, weekday: $weekday, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class $WeeklyNotificationCopyWith<$Res> implements $NotificationRequestCopyWith<$Res> {
  factory $WeeklyNotificationCopyWith(WeeklyNotification value, $Res Function(WeeklyNotification) _then) = _$WeeklyNotificationCopyWithImpl;
@override @useResult
$Res call({
 NotificationPayload payload, String title, String body, NotificationChannel channel, int weekday, int minutes
});


@override $NotificationPayloadCopyWith<$Res> get payload;@override $NotificationChannelCopyWith<$Res> get channel;

}
/// @nodoc
class _$WeeklyNotificationCopyWithImpl<$Res>
    implements $WeeklyNotificationCopyWith<$Res> {
  _$WeeklyNotificationCopyWithImpl(this._self, this._then);

  final WeeklyNotification _self;
  final $Res Function(WeeklyNotification) _then;

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payload = null,Object? title = null,Object? body = null,Object? channel = null,Object? weekday = null,Object? minutes = null,}) {
  return _then(WeeklyNotification(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as NotificationPayload,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as NotificationChannel,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<$Res> get payload {
  
  return $NotificationPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}/// Create a copy of NotificationRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationChannelCopyWith<$Res> get channel {
  
  return $NotificationChannelCopyWith<$Res>(_self.channel, (value) {
    return _then(_self.copyWith(channel: value));
  });
}
}

// dart format on
