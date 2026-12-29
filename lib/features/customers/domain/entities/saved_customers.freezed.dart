// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_customers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedCustomers {

 List<Customer> get customers; int get total; DateTime get savedAt;
/// Create a copy of SavedCustomers
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCustomersCopyWith<SavedCustomers> get copyWith => _$SavedCustomersCopyWithImpl<SavedCustomers>(this as SavedCustomers, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedCustomers;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedCustomers&&const DeepCollectionEquality().equals(other.customers, _this.customers)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt));
}


@override
int get hashCode {
  final _this = this as SavedCustomers;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.customers),_this.total,_this.savedAt);
}

@override
String toString() {
  final _this = this as SavedCustomers;
  return 'SavedCustomers(customers: ${_this.customers}, total: ${_this.total}, savedAt: ${_this.savedAt})';
}


}

/// @nodoc
abstract mixin class $SavedCustomersCopyWith<$Res>  {
  factory $SavedCustomersCopyWith(SavedCustomers value, $Res Function(SavedCustomers) _then) = _$SavedCustomersCopyWithImpl;
@useResult
$Res call({
 List<Customer> customers, int total, DateTime savedAt
});




}
/// @nodoc
class _$SavedCustomersCopyWithImpl<$Res>
    implements $SavedCustomersCopyWith<$Res> {
  _$SavedCustomersCopyWithImpl(this._self, this._then);

  final SavedCustomers _self;
  final $Res Function(SavedCustomers) _then;

/// Create a copy of SavedCustomers
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customers = null,Object? total = null,Object? savedAt = null,}) {
  return _then(SavedCustomers(
customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedCustomers].
extension SavedCustomersPatterns on SavedCustomers {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedCustomers value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedCustomers() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedCustomers value)  $default,){
final _that = this;
switch (_that) {
case _SavedCustomers():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedCustomers value)?  $default,){
final _that = this;
switch (_that) {
case _SavedCustomers() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Customer> customers,  int total,  DateTime savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedCustomers() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Customer> customers,  int total,  DateTime savedAt)  $default,) {final _that = this;
switch (_that) {
case _SavedCustomers():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Customer> customers,  int total,  DateTime savedAt)?  $default,) {final _that = this;
switch (_that) {
case _SavedCustomers() when $default != null:
return $default(_that.customers,_that.total,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SavedCustomers implements SavedCustomers {
  const _SavedCustomers({required  List<Customer> customers, required this.total, required this.savedAt}): _customers = customers;
  

 final  List<Customer> _customers;
@override List<Customer> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

@override final  int total;
@override final  DateTime savedAt;

/// Create a copy of SavedCustomers
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedCustomersCopyWith<_SavedCustomers> get copyWith => __$SavedCustomersCopyWithImpl<_SavedCustomers>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedCustomers&&const DeepCollectionEquality().equals(other.customers, _customers)&&(identical(other.total, total) || other.total == total)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_customers),total,savedAt);
}

@override
String toString() {
    return 'SavedCustomers(customers: $customers, total: $total, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$SavedCustomersCopyWith<$Res> implements $SavedCustomersCopyWith<$Res> {
  factory _$SavedCustomersCopyWith(_SavedCustomers value, $Res Function(_SavedCustomers) _then) = __$SavedCustomersCopyWithImpl;
@override @useResult
$Res call({
 List<Customer> customers, int total, DateTime savedAt
});




}
/// @nodoc
class __$SavedCustomersCopyWithImpl<$Res>
    implements _$SavedCustomersCopyWith<$Res> {
  __$SavedCustomersCopyWithImpl(this._self, this._then);

  final _SavedCustomers _self;
  final $Res Function(_SavedCustomers) _then;

/// Create a copy of SavedCustomers
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customers = null,Object? total = null,Object? savedAt = null,}) {
  return _then(_SavedCustomers(
customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
