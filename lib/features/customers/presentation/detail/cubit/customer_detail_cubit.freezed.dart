// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerDetailState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerDetailState()';
}


}

/// @nodoc
class $CustomerDetailStateCopyWith<$Res>  {
$CustomerDetailStateCopyWith(CustomerDetailState _, $Res Function(CustomerDetailState) __);
}


/// Adds pattern-matching-related methods to [CustomerDetailState].
extension CustomerDetailStatePatterns on CustomerDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CustomerDetailLoading value)?  loading,TResult Function( CustomerDetailLoaded value)?  loaded,TResult Function( CustomerDetailFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CustomerDetailLoading() when loading != null:
return loading(_that);case CustomerDetailLoaded() when loaded != null:
return loaded(_that);case CustomerDetailFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CustomerDetailLoading value)  loading,required TResult Function( CustomerDetailLoaded value)  loaded,required TResult Function( CustomerDetailFailed value)  failed,}){
final _that = this;
switch (_that) {
case CustomerDetailLoading():
return loading(_that);case CustomerDetailLoaded():
return loaded(_that);case CustomerDetailFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CustomerDetailLoading value)?  loading,TResult? Function( CustomerDetailLoaded value)?  loaded,TResult? Function( CustomerDetailFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CustomerDetailLoading() when loading != null:
return loading(_that);case CustomerDetailLoaded() when loaded != null:
return loaded(_that);case CustomerDetailFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( CustomerDetail detail)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CustomerDetailLoading() when loading != null:
return loading();case CustomerDetailLoaded() when loaded != null:
return loaded(_that.detail);case CustomerDetailFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( CustomerDetail detail)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case CustomerDetailLoading():
return loading();case CustomerDetailLoaded():
return loaded(_that.detail);case CustomerDetailFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( CustomerDetail detail)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case CustomerDetailLoading() when loading != null:
return loading();case CustomerDetailLoaded() when loaded != null:
return loaded(_that.detail);case CustomerDetailFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CustomerDetailLoading implements CustomerDetailState {
  const CustomerDetailLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerDetailState.loading()';
}


}




/// @nodoc


class CustomerDetailLoaded implements CustomerDetailState {
  const CustomerDetailLoaded(this.detail);
  

 final  CustomerDetail detail;

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerDetailLoadedCopyWith<CustomerDetailLoaded> get copyWith => _$CustomerDetailLoadedCopyWithImpl<CustomerDetailLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetailLoaded&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,detail);
}

@override
String toString() {
    return 'CustomerDetailState.loaded(detail: $detail)';
}


}

/// @nodoc
abstract mixin class $CustomerDetailLoadedCopyWith<$Res> implements $CustomerDetailStateCopyWith<$Res> {
  factory $CustomerDetailLoadedCopyWith(CustomerDetailLoaded value, $Res Function(CustomerDetailLoaded) _then) = _$CustomerDetailLoadedCopyWithImpl;
@useResult
$Res call({
 CustomerDetail detail
});


$CustomerDetailCopyWith<$Res> get detail;

}
/// @nodoc
class _$CustomerDetailLoadedCopyWithImpl<$Res>
    implements $CustomerDetailLoadedCopyWith<$Res> {
  _$CustomerDetailLoadedCopyWithImpl(this._self, this._then);

  final CustomerDetailLoaded _self;
  final $Res Function(CustomerDetailLoaded) _then;

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? detail = null,}) {
  return _then(CustomerDetailLoaded(
null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as CustomerDetail,
  ));
}

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerDetailCopyWith<$Res> get detail {
  
  return $CustomerDetailCopyWith<$Res>(_self.detail, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}

/// @nodoc


class CustomerDetailFailed implements CustomerDetailState {
  const CustomerDetailFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerDetailFailedCopyWith<CustomerDetailFailed> get copyWith => _$CustomerDetailFailedCopyWithImpl<CustomerDetailFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerDetailFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CustomerDetailState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CustomerDetailFailedCopyWith<$Res> implements $CustomerDetailStateCopyWith<$Res> {
  factory $CustomerDetailFailedCopyWith(CustomerDetailFailed value, $Res Function(CustomerDetailFailed) _then) = _$CustomerDetailFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CustomerDetailFailedCopyWithImpl<$Res>
    implements $CustomerDetailFailedCopyWith<$Res> {
  _$CustomerDetailFailedCopyWithImpl(this._self, this._then);

  final CustomerDetailFailed _self;
  final $Res Function(CustomerDetailFailed) _then;

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CustomerDetailFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CustomerDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
