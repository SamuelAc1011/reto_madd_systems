// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finding_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FindingState {

/// Hallazgos, con el celular como llave.
 Map<String, List<Finding>> get findingsByPhone;
/// Create a copy of FindingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FindingStateCopyWith<FindingState> get copyWith => _$FindingStateCopyWithImpl<FindingState>(this as FindingState, _$identity);

  /// Serializes this FindingState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FindingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FindingState&&const DeepCollectionEquality().equals(other.findingsByPhone, _this.findingsByPhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FindingState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.findingsByPhone));
}

@override
String toString() {
  final _this = this as FindingState;
  return 'FindingState(findingsByPhone: ${_this.findingsByPhone})';
}


}

/// @nodoc
abstract mixin class $FindingStateCopyWith<$Res>  {
  factory $FindingStateCopyWith(FindingState value, $Res Function(FindingState) _then) = _$FindingStateCopyWithImpl;
@useResult
$Res call({
 Map<String, List<Finding>> findingsByPhone
});




}
/// @nodoc
class _$FindingStateCopyWithImpl<$Res>
    implements $FindingStateCopyWith<$Res> {
  _$FindingStateCopyWithImpl(this._self, this._then);

  final FindingState _self;
  final $Res Function(FindingState) _then;

/// Create a copy of FindingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? findingsByPhone = null,}) {
  return _then(FindingState(
findingsByPhone: null == findingsByPhone ? _self.findingsByPhone : findingsByPhone // ignore: cast_nullable_to_non_nullable
as Map<String, List<Finding>>,
  ));
}

}


/// Adds pattern-matching-related methods to [FindingState].
extension FindingStatePatterns on FindingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FindingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FindingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FindingState value)  $default,){
final _that = this;
switch (_that) {
case _FindingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FindingState value)?  $default,){
final _that = this;
switch (_that) {
case _FindingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, List<Finding>> findingsByPhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FindingState() when $default != null:
return $default(_that.findingsByPhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, List<Finding>> findingsByPhone)  $default,) {final _that = this;
switch (_that) {
case _FindingState():
return $default(_that.findingsByPhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, List<Finding>> findingsByPhone)?  $default,) {final _that = this;
switch (_that) {
case _FindingState() when $default != null:
return $default(_that.findingsByPhone);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FindingState implements FindingState {
  const _FindingState({ Map<String, List<Finding>> findingsByPhone = const <String, List<Finding>>{}}): _findingsByPhone = findingsByPhone;
  factory _FindingState.fromJson(Map<String, dynamic> json) => _$FindingStateFromJson(json);

/// Hallazgos, con el celular como llave.
 final  Map<String, List<Finding>> _findingsByPhone;
/// Hallazgos, con el celular como llave.
@override@JsonKey() Map<String, List<Finding>> get findingsByPhone {
  if (_findingsByPhone is EqualUnmodifiableMapView) return _findingsByPhone;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_findingsByPhone);
}


/// Create a copy of FindingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FindingStateCopyWith<_FindingState> get copyWith => __$FindingStateCopyWithImpl<_FindingState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FindingStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FindingState&&const DeepCollectionEquality().equals(other.findingsByPhone, _findingsByPhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_findingsByPhone));
}

@override
String toString() {
    return 'FindingState(findingsByPhone: $findingsByPhone)';
}


}

/// @nodoc
abstract mixin class _$FindingStateCopyWith<$Res> implements $FindingStateCopyWith<$Res> {
  factory _$FindingStateCopyWith(_FindingState value, $Res Function(_FindingState) _then) = __$FindingStateCopyWithImpl;
@override @useResult
$Res call({
 Map<String, List<Finding>> findingsByPhone
});




}
/// @nodoc
class __$FindingStateCopyWithImpl<$Res>
    implements _$FindingStateCopyWith<$Res> {
  __$FindingStateCopyWithImpl(this._self, this._then);

  final _FindingState _self;
  final $Res Function(_FindingState) _then;

/// Create a copy of FindingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? findingsByPhone = null,}) {
  return _then(_FindingState(
findingsByPhone: null == findingsByPhone ? _self._findingsByPhone : findingsByPhone // ignore: cast_nullable_to_non_nullable
as Map<String, List<Finding>>,
  ));
}


}

// dart format on
