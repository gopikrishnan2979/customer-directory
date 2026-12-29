// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_customers_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedCustomersDto {

 List<CustomerDto> get customers; int get total; DateTime get savedAt;
/// Create a copy of SavedCustomersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCustomersDtoCopyWith<SavedCustomersDto> get copyWith => _$SavedCustomersDtoCopyWithImpl<SavedCustomersDto>(this as SavedCustomersDto, _$identity);

  /// Serializes this SavedCustomersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedCustomersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedCustomersDto&&const DeepCollectionEquality().equals(other.customers, _this.customers)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedCustomersDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.customers),_this.total,_this.savedAt);
}

@override
String toString() {
  final _this = this as SavedCustomersDto;
  return 'SavedCustomersDto(customers: ${_this.customers}, total: ${_this.total}, savedAt: ${_this.savedAt})';
}


}

/// @nodoc
abstract mixin class $SavedCustomersDtoCopyWith<$Res>  {
  factory $SavedCustomersDtoCopyWith(SavedCustomersDto value, $Res Function(SavedCustomersDto) _then) = _$SavedCustomersDtoCopyWithImpl;
@useResult
$Res call({
 List<CustomerDto> customers, int total, DateTime savedAt
});




}
/// @nodoc
class _$SavedCustomersDtoCopyWithImpl<$Res>
    implements $SavedCustomersDtoCopyWith<$Res> {
  _$SavedCustomersDtoCopyWithImpl(this._self, this._then);

  final SavedCustomersDto _self;
  final $Res Function(SavedCustomersDto) _then;

/// Create a copy of SavedCustomersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customers = null,Object? total = null,Object? savedAt = null,}) {
  return _then(SavedCustomersDto(
customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<CustomerDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedCustomersDto].
extension SavedCustomersDtoPatterns on SavedCustomersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedCustomersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedCustomersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedCustomersDto value)  $default,){
final _that = this;
switch (_that) {
case _SavedCustomersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedCustomersDto value)?  $default,){
final _that = this;
switch (_that) {
case _SavedCustomersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CustomerDto> customers,  int total,  DateTime savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedCustomersDto() when $default != null:
return $default(_that.customers,_that.total,_that.savedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CustomerDto> customers,  int total,  DateTime savedAt)  $default,) {final _that = this;
switch (_that) {
case _SavedCustomersDto():
return $default(_that.customers,_that.total,_that.savedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CustomerDto> customers,  int total,  DateTime savedAt)?  $default,) {final _that = this;
switch (_that) {
case _SavedCustomersDto() when $default != null:
return $default(_that.customers,_that.total,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavedCustomersDto implements SavedCustomersDto {
  const _SavedCustomersDto({required  List<CustomerDto> customers, required this.total, required this.savedAt}): _customers = customers;
  factory _SavedCustomersDto.fromJson(Map<String, dynamic> json) => _$SavedCustomersDtoFromJson(json);

 final  List<CustomerDto> _customers;
@override List<CustomerDto> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

@override final  int total;
@override final  DateTime savedAt;

/// Create a copy of SavedCustomersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedCustomersDtoCopyWith<_SavedCustomersDto> get copyWith => __$SavedCustomersDtoCopyWithImpl<_SavedCustomersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedCustomersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedCustomersDto&&const DeepCollectionEquality().equals(other.customers, _customers)&&(identical(other.total, total) || other.total == total)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_customers),total,savedAt);
}

@override
String toString() {
    return 'SavedCustomersDto(customers: $customers, total: $total, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$SavedCustomersDtoCopyWith<$Res> implements $SavedCustomersDtoCopyWith<$Res> {
  factory _$SavedCustomersDtoCopyWith(_SavedCustomersDto value, $Res Function(_SavedCustomersDto) _then) = __$SavedCustomersDtoCopyWithImpl;
@override @useResult
$Res call({
 List<CustomerDto> customers, int total, DateTime savedAt
});




}
/// @nodoc
class __$SavedCustomersDtoCopyWithImpl<$Res>
    implements _$SavedCustomersDtoCopyWith<$Res> {
  __$SavedCustomersDtoCopyWithImpl(this._self, this._then);

  final _SavedCustomersDto _self;
  final $Res Function(_SavedCustomersDto) _then;

/// Create a copy of SavedCustomersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customers = null,Object? total = null,Object? savedAt = null,}) {
  return _then(_SavedCustomersDto(
customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<CustomerDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
