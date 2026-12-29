// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerInsights {

 int get customerCount; Map<CustomerDimension, List<Tally>> get tallies;
/// Create a copy of CustomerInsights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerInsightsCopyWith<CustomerInsights> get copyWith => _$CustomerInsightsCopyWithImpl<CustomerInsights>(this as CustomerInsights, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerInsights;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerInsights&&(identical(other.customerCount, _this.customerCount) || other.customerCount == _this.customerCount)&&const DeepCollectionEquality().equals(other.tallies, _this.tallies));
}


@override
int get hashCode {
  final _this = this as CustomerInsights;
  return Object.hash(runtimeType,_this.customerCount,const DeepCollectionEquality().hash(_this.tallies));
}

@override
String toString() {
  final _this = this as CustomerInsights;
  return 'CustomerInsights(customerCount: ${_this.customerCount}, tallies: ${_this.tallies})';
}


}

/// @nodoc
abstract mixin class $CustomerInsightsCopyWith<$Res>  {
  factory $CustomerInsightsCopyWith(CustomerInsights value, $Res Function(CustomerInsights) _then) = _$CustomerInsightsCopyWithImpl;
@useResult
$Res call({
 int customerCount, Map<CustomerDimension, List<Tally>> tallies
});




}
/// @nodoc
class _$CustomerInsightsCopyWithImpl<$Res>
    implements $CustomerInsightsCopyWith<$Res> {
  _$CustomerInsightsCopyWithImpl(this._self, this._then);

  final CustomerInsights _self;
  final $Res Function(CustomerInsights) _then;

/// Create a copy of CustomerInsights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerCount = null,Object? tallies = null,}) {
  return _then(CustomerInsights(
customerCount: null == customerCount ? _self.customerCount : customerCount // ignore: cast_nullable_to_non_nullable
as int,tallies: null == tallies ? _self.tallies : tallies // ignore: cast_nullable_to_non_nullable
as Map<CustomerDimension, List<Tally>>,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerInsights].
extension CustomerInsightsPatterns on CustomerInsights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerInsights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerInsights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerInsights value)  $default,){
final _that = this;
switch (_that) {
case _CustomerInsights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerInsights value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerInsights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int customerCount,  Map<CustomerDimension, List<Tally>> tallies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerInsights() when $default != null:
return $default(_that.customerCount,_that.tallies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int customerCount,  Map<CustomerDimension, List<Tally>> tallies)  $default,) {final _that = this;
switch (_that) {
case _CustomerInsights():
return $default(_that.customerCount,_that.tallies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int customerCount,  Map<CustomerDimension, List<Tally>> tallies)?  $default,) {final _that = this;
switch (_that) {
case _CustomerInsights() when $default != null:
return $default(_that.customerCount,_that.tallies);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerInsights extends CustomerInsights {
  const _CustomerInsights({required this.customerCount, required  Map<CustomerDimension, List<Tally>> tallies}): _tallies = tallies,super._();
  

@override final  int customerCount;
 final  Map<CustomerDimension, List<Tally>> _tallies;
@override Map<CustomerDimension, List<Tally>> get tallies {
  if (_tallies is EqualUnmodifiableMapView) return _tallies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tallies);
}


/// Create a copy of CustomerInsights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerInsightsCopyWith<_CustomerInsights> get copyWith => __$CustomerInsightsCopyWithImpl<_CustomerInsights>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerInsights&&(identical(other.customerCount, customerCount) || other.customerCount == customerCount)&&const DeepCollectionEquality().equals(other.tallies, _tallies));
}


@override
int get hashCode {
    return Object.hash(runtimeType,customerCount,const DeepCollectionEquality().hash(_tallies));
}

@override
String toString() {
    return 'CustomerInsights(customerCount: $customerCount, tallies: $tallies)';
}


}

/// @nodoc
abstract mixin class _$CustomerInsightsCopyWith<$Res> implements $CustomerInsightsCopyWith<$Res> {
  factory _$CustomerInsightsCopyWith(_CustomerInsights value, $Res Function(_CustomerInsights) _then) = __$CustomerInsightsCopyWithImpl;
@override @useResult
$Res call({
 int customerCount, Map<CustomerDimension, List<Tally>> tallies
});




}
/// @nodoc
class __$CustomerInsightsCopyWithImpl<$Res>
    implements _$CustomerInsightsCopyWith<$Res> {
  __$CustomerInsightsCopyWithImpl(this._self, this._then);

  final _CustomerInsights _self;
  final $Res Function(_CustomerInsights) _then;

/// Create a copy of CustomerInsights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerCount = null,Object? tallies = null,}) {
  return _then(_CustomerInsights(
customerCount: null == customerCount ? _self.customerCount : customerCount // ignore: cast_nullable_to_non_nullable
as int,tallies: null == tallies ? _self._tallies : tallies // ignore: cast_nullable_to_non_nullable
as Map<CustomerDimension, List<Tally>>,
  ));
}


}

// dart format on
