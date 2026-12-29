// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerPage {

 List<Customer> get customers; int get total;
/// Create a copy of CustomerPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerPageCopyWith<CustomerPage> get copyWith => _$CustomerPageCopyWithImpl<CustomerPage>(this as CustomerPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerPage&&const DeepCollectionEquality().equals(other.customers, _this.customers)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as CustomerPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.customers),_this.total);
}

@override
String toString() {
  final _this = this as CustomerPage;
  return 'CustomerPage(customers: ${_this.customers}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $CustomerPageCopyWith<$Res>  {
  factory $CustomerPageCopyWith(CustomerPage value, $Res Function(CustomerPage) _then) = _$CustomerPageCopyWithImpl;
@useResult
$Res call({
 List<Customer> customers, int total
});




}
/// @nodoc
class _$CustomerPageCopyWithImpl<$Res>
    implements $CustomerPageCopyWith<$Res> {
  _$CustomerPageCopyWithImpl(this._self, this._then);

  final CustomerPage _self;
  final $Res Function(CustomerPage) _then;

/// Create a copy of CustomerPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customers = null,Object? total = null,}) {
  return _then(CustomerPage(
customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerPage].
extension CustomerPagePatterns on CustomerPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerPage value)  $default,){
final _that = this;
switch (_that) {
case _CustomerPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerPage value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Customer> customers,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerPage() when $default != null:
return $default(_that.customers,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Customer> customers,  int total)  $default,) {final _that = this;
switch (_that) {
case _CustomerPage():
return $default(_that.customers,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Customer> customers,  int total)?  $default,) {final _that = this;
switch (_that) {
case _CustomerPage() when $default != null:
return $default(_that.customers,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerPage implements CustomerPage {
  const _CustomerPage({required  List<Customer> customers, required this.total}): _customers = customers;
  

 final  List<Customer> _customers;
@override List<Customer> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

@override final  int total;

/// Create a copy of CustomerPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerPageCopyWith<_CustomerPage> get copyWith => __$CustomerPageCopyWithImpl<_CustomerPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerPage&&const DeepCollectionEquality().equals(other.customers, _customers)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_customers),total);
}

@override
String toString() {
    return 'CustomerPage(customers: $customers, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CustomerPageCopyWith<$Res> implements $CustomerPageCopyWith<$Res> {
  factory _$CustomerPageCopyWith(_CustomerPage value, $Res Function(_CustomerPage) _then) = __$CustomerPageCopyWithImpl;
@override @useResult
$Res call({
 List<Customer> customers, int total
});




}
/// @nodoc
class __$CustomerPageCopyWithImpl<$Res>
    implements _$CustomerPageCopyWith<$Res> {
  __$CustomerPageCopyWithImpl(this._self, this._then);

  final _CustomerPage _self;
  final $Res Function(_CustomerPage) _then;

/// Create a copy of CustomerPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customers = null,Object? total = null,}) {
  return _then(_CustomerPage(
customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
