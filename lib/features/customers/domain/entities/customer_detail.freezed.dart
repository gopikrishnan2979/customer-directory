// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerDetail {

 Customer get customer; String get phone;/// Street, city line and country. Empty when there is no address.
 List<String> get addressLines;
/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerDetailCopyWith<CustomerDetail> get copyWith => _$CustomerDetailCopyWithImpl<CustomerDetail>(this as CustomerDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetail&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&const DeepCollectionEquality().equals(other.addressLines, _this.addressLines));
}


@override
int get hashCode {
  final _this = this as CustomerDetail;
  return Object.hash(runtimeType,_this.customer,_this.phone,const DeepCollectionEquality().hash(_this.addressLines));
}

@override
String toString() {
  final _this = this as CustomerDetail;
  return 'CustomerDetail(customer: ${_this.customer}, phone: ${_this.phone}, addressLines: ${_this.addressLines})';
}


}

/// @nodoc
abstract mixin class $CustomerDetailCopyWith<$Res>  {
  factory $CustomerDetailCopyWith(CustomerDetail value, $Res Function(CustomerDetail) _then) = _$CustomerDetailCopyWithImpl;
@useResult
$Res call({
 Customer customer, String phone, List<String> addressLines
});


$CustomerCopyWith<$Res> get customer;

}
/// @nodoc
class _$CustomerDetailCopyWithImpl<$Res>
    implements $CustomerDetailCopyWith<$Res> {
  _$CustomerDetailCopyWithImpl(this._self, this._then);

  final CustomerDetail _self;
  final $Res Function(CustomerDetail) _then;

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customer = null,Object? phone = null,Object? addressLines = null,}) {
  return _then(CustomerDetail(
customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Customer,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,addressLines: null == addressLines ? _self.addressLines : addressLines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerCopyWith<$Res> get customer {
  
  return $CustomerCopyWith<$Res>(_self.customer, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerDetail].
extension CustomerDetailPatterns on CustomerDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerDetail value)  $default,){
final _that = this;
switch (_that) {
case _CustomerDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerDetail value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Customer customer,  String phone,  List<String> addressLines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
return $default(_that.customer,_that.phone,_that.addressLines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Customer customer,  String phone,  List<String> addressLines)  $default,) {final _that = this;
switch (_that) {
case _CustomerDetail():
return $default(_that.customer,_that.phone,_that.addressLines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Customer customer,  String phone,  List<String> addressLines)?  $default,) {final _that = this;
switch (_that) {
case _CustomerDetail() when $default != null:
return $default(_that.customer,_that.phone,_that.addressLines);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerDetail implements CustomerDetail {
  const _CustomerDetail({required this.customer, this.phone = '',  List<String> addressLines = const <String>[]}): _addressLines = addressLines;
  

@override final  Customer customer;
@override@JsonKey() final  String phone;
/// Street, city line and country. Empty when there is no address.
 final  List<String> _addressLines;
/// Street, city line and country. Empty when there is no address.
@override@JsonKey() List<String> get addressLines {
  if (_addressLines is EqualUnmodifiableListView) return _addressLines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addressLines);
}


/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerDetailCopyWith<_CustomerDetail> get copyWith => __$CustomerDetailCopyWithImpl<_CustomerDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerDetail&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.phone, phone) || other.phone == phone)&&const DeepCollectionEquality().equals(other.addressLines, _addressLines));
}


@override
int get hashCode {
    return Object.hash(runtimeType,customer,phone,const DeepCollectionEquality().hash(_addressLines));
}

@override
String toString() {
    return 'CustomerDetail(customer: $customer, phone: $phone, addressLines: $addressLines)';
}


}

/// @nodoc
abstract mixin class _$CustomerDetailCopyWith<$Res> implements $CustomerDetailCopyWith<$Res> {
  factory _$CustomerDetailCopyWith(_CustomerDetail value, $Res Function(_CustomerDetail) _then) = __$CustomerDetailCopyWithImpl;
@override @useResult
$Res call({
 Customer customer, String phone, List<String> addressLines
});


@override $CustomerCopyWith<$Res> get customer;

}
/// @nodoc
class __$CustomerDetailCopyWithImpl<$Res>
    implements _$CustomerDetailCopyWith<$Res> {
  __$CustomerDetailCopyWithImpl(this._self, this._then);

  final _CustomerDetail _self;
  final $Res Function(_CustomerDetail) _then;

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customer = null,Object? phone = null,Object? addressLines = null,}) {
  return _then(_CustomerDetail(
customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Customer,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,addressLines: null == addressLines ? _self._addressLines : addressLines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of CustomerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerCopyWith<$Res> get customer {
  
  return $CustomerCopyWith<$Res>(_self.customer, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
