// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticesResponseDto {

 DateTime get serverTime; List<NoticeDto> get notices;
/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesResponseDtoCopyWith<NoticesResponseDto> get copyWith => _$NoticesResponseDtoCopyWithImpl<NoticesResponseDto>(this as NoticesResponseDto, _$identity);

  /// Serializes this NoticesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(notices));

@override
String toString() {
  return 'NoticesResponseDto(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class $NoticesResponseDtoCopyWith<$Res>  {
  factory $NoticesResponseDtoCopyWith(NoticesResponseDto value, $Res Function(NoticesResponseDto) _then) = _$NoticesResponseDtoCopyWithImpl;
@useResult
$Res call({
 DateTime serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class _$NoticesResponseDtoCopyWithImpl<$Res>
    implements $NoticesResponseDtoCopyWith<$Res> {
  _$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final NoticesResponseDto _self;
  final $Res Function(NoticesResponseDto) _then;

/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_self.copyWith(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesResponseDto].
extension NoticesResponseDtoPatterns on NoticesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime serverTime,  List<NoticeDto> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime serverTime,  List<NoticeDto> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticesResponseDto():
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime serverTime,  List<NoticeDto> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticesResponseDto() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _NoticesResponseDto implements NoticesResponseDto {
  const _NoticesResponseDto({required this.serverTime, required final  List<NoticeDto> notices}): _notices = notices;
  factory _NoticesResponseDto.fromJson(Map<String, dynamic> json) => _$NoticesResponseDtoFromJson(json);

@override final  DateTime serverTime;
 final  List<NoticeDto> _notices;
@override List<NoticeDto> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesResponseDtoCopyWith<_NoticesResponseDto> get copyWith => __$NoticesResponseDtoCopyWithImpl<_NoticesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other._notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));

@override
String toString() {
  return 'NoticesResponseDto(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticesResponseDtoCopyWith<$Res> implements $NoticesResponseDtoCopyWith<$Res> {
  factory _$NoticesResponseDtoCopyWith(_NoticesResponseDto value, $Res Function(_NoticesResponseDto) _then) = __$NoticesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime serverTime, List<NoticeDto> notices
});




}
/// @nodoc
class __$NoticesResponseDtoCopyWithImpl<$Res>
    implements _$NoticesResponseDtoCopyWith<$Res> {
  __$NoticesResponseDtoCopyWithImpl(this._self, this._then);

  final _NoticesResponseDto _self;
  final $Res Function(_NoticesResponseDto) _then;

/// Create a copy of NoticesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticesResponseDto(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeDto>,
  ));
}


}

// dart format on
