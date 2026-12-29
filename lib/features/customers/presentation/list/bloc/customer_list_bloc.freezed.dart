// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerListEvent()';
}


}

/// @nodoc
class $CustomerListEventCopyWith<$Res>  {
$CustomerListEventCopyWith(CustomerListEvent _, $Res Function(CustomerListEvent) __);
}


/// Adds pattern-matching-related methods to [CustomerListEvent].
extension CustomerListEventPatterns on CustomerListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CustomerListLoadRequested value)?  loadRequested,TResult Function( CustomerListRefreshRequested value)?  refreshRequested,TResult Function( CustomerListNextPageRequested value)?  nextPageRequested,TResult Function( CustomerListQueryChanged value)?  queryChanged,TResult Function( CustomerListFilterChanged value)?  filterChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CustomerListLoadRequested() when loadRequested != null:
return loadRequested(_that);case CustomerListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CustomerListNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case CustomerListQueryChanged() when queryChanged != null:
return queryChanged(_that);case CustomerListFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CustomerListLoadRequested value)  loadRequested,required TResult Function( CustomerListRefreshRequested value)  refreshRequested,required TResult Function( CustomerListNextPageRequested value)  nextPageRequested,required TResult Function( CustomerListQueryChanged value)  queryChanged,required TResult Function( CustomerListFilterChanged value)  filterChanged,}){
final _that = this;
switch (_that) {
case CustomerListLoadRequested():
return loadRequested(_that);case CustomerListRefreshRequested():
return refreshRequested(_that);case CustomerListNextPageRequested():
return nextPageRequested(_that);case CustomerListQueryChanged():
return queryChanged(_that);case CustomerListFilterChanged():
return filterChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CustomerListLoadRequested value)?  loadRequested,TResult? Function( CustomerListRefreshRequested value)?  refreshRequested,TResult? Function( CustomerListNextPageRequested value)?  nextPageRequested,TResult? Function( CustomerListQueryChanged value)?  queryChanged,TResult? Function( CustomerListFilterChanged value)?  filterChanged,}){
final _that = this;
switch (_that) {
case CustomerListLoadRequested() when loadRequested != null:
return loadRequested(_that);case CustomerListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CustomerListNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case CustomerListQueryChanged() when queryChanged != null:
return queryChanged(_that);case CustomerListFilterChanged() when filterChanged != null:
return filterChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function()?  refreshRequested,TResult Function()?  nextPageRequested,TResult Function( String query)?  queryChanged,TResult Function( CustomerFilter? filter)?  filterChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CustomerListLoadRequested() when loadRequested != null:
return loadRequested();case CustomerListRefreshRequested() when refreshRequested != null:
return refreshRequested();case CustomerListNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case CustomerListQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case CustomerListFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function()  refreshRequested,required TResult Function()  nextPageRequested,required TResult Function( String query)  queryChanged,required TResult Function( CustomerFilter? filter)  filterChanged,}) {final _that = this;
switch (_that) {
case CustomerListLoadRequested():
return loadRequested();case CustomerListRefreshRequested():
return refreshRequested();case CustomerListNextPageRequested():
return nextPageRequested();case CustomerListQueryChanged():
return queryChanged(_that.query);case CustomerListFilterChanged():
return filterChanged(_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function()?  refreshRequested,TResult? Function()?  nextPageRequested,TResult? Function( String query)?  queryChanged,TResult? Function( CustomerFilter? filter)?  filterChanged,}) {final _that = this;
switch (_that) {
case CustomerListLoadRequested() when loadRequested != null:
return loadRequested();case CustomerListRefreshRequested() when refreshRequested != null:
return refreshRequested();case CustomerListNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case CustomerListQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case CustomerListFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class CustomerListLoadRequested implements CustomerListEvent {
  const CustomerListLoadRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerListEvent.loadRequested()';
}


}




/// @nodoc


class CustomerListRefreshRequested implements CustomerListEvent {
  const CustomerListRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerListEvent.refreshRequested()';
}


}




/// @nodoc


class CustomerListNextPageRequested implements CustomerListEvent {
  const CustomerListNextPageRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListNextPageRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CustomerListEvent.nextPageRequested()';
}


}




/// @nodoc


class CustomerListQueryChanged implements CustomerListEvent {
  const CustomerListQueryChanged(this.query);
  

 final  String query;

/// Create a copy of CustomerListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerListQueryChangedCopyWith<CustomerListQueryChanged> get copyWith => _$CustomerListQueryChangedCopyWithImpl<CustomerListQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CustomerListEvent.queryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $CustomerListQueryChangedCopyWith<$Res> implements $CustomerListEventCopyWith<$Res> {
  factory $CustomerListQueryChangedCopyWith(CustomerListQueryChanged value, $Res Function(CustomerListQueryChanged) _then) = _$CustomerListQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CustomerListQueryChangedCopyWithImpl<$Res>
    implements $CustomerListQueryChangedCopyWith<$Res> {
  _$CustomerListQueryChangedCopyWithImpl(this._self, this._then);

  final CustomerListQueryChanged _self;
  final $Res Function(CustomerListQueryChanged) _then;

/// Create a copy of CustomerListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CustomerListQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CustomerListFilterChanged implements CustomerListEvent {
  const CustomerListFilterChanged(this.filter);
  

 final  CustomerFilter? filter;

/// Create a copy of CustomerListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerListFilterChangedCopyWith<CustomerListFilterChanged> get copyWith => _$CustomerListFilterChangedCopyWithImpl<CustomerListFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'CustomerListEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $CustomerListFilterChangedCopyWith<$Res> implements $CustomerListEventCopyWith<$Res> {
  factory $CustomerListFilterChangedCopyWith(CustomerListFilterChanged value, $Res Function(CustomerListFilterChanged) _then) = _$CustomerListFilterChangedCopyWithImpl;
@useResult
$Res call({
 CustomerFilter? filter
});


$CustomerFilterCopyWith<$Res>? get filter;

}
/// @nodoc
class _$CustomerListFilterChangedCopyWithImpl<$Res>
    implements $CustomerListFilterChangedCopyWith<$Res> {
  _$CustomerListFilterChangedCopyWithImpl(this._self, this._then);

  final CustomerListFilterChanged _self;
  final $Res Function(CustomerListFilterChanged) _then;

/// Create a copy of CustomerListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = freezed,}) {
  return _then(CustomerListFilterChanged(
freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CustomerFilter?,
  ));
}

/// Create a copy of CustomerListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $CustomerFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc
mixin _$CustomerListState {

 CustomerListStatus get status;/// Pages of the full list loaded so far. Kept during a search, so clearing
/// it brings the list back without a request.
 List<Customer> get customers;/// How many customers exist on the server.
 int get total;/// Every result of the current search or filter; null when showing the full
/// list.
 List<Customer>? get matches;/// How many of [matches] are on screen.
 int get matchesShown; String get query; CustomerFilter? get filter; bool get isSearching; bool get isRefreshing; NextPageStatus get nextPage;/// Why the last load failed. With [CustomerListStatus.ready] the list is
/// still usable and this only needs a short message.
 Failure? get failure;/// Set while showing the list saved on the device, because we are offline.
 DateTime? get savedAt;
/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerListStateCopyWith<CustomerListState> get copyWith => _$CustomerListStateCopyWithImpl<CustomerListState>(this as CustomerListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerListState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.customers, _this.customers)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.matches, _this.matches)&&(identical(other.matchesShown, _this.matchesShown) || other.matchesShown == _this.matchesShown)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.isSearching, _this.isSearching) || other.isSearching == _this.isSearching)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.nextPage, _this.nextPage) || other.nextPage == _this.nextPage)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt));
}


@override
int get hashCode {
  final _this = this as CustomerListState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.customers),_this.total,const DeepCollectionEquality().hash(_this.matches),_this.matchesShown,_this.query,_this.filter,_this.isSearching,_this.isRefreshing,_this.nextPage,_this.failure,_this.savedAt);
}

@override
String toString() {
  final _this = this as CustomerListState;
  return 'CustomerListState(status: ${_this.status}, customers: ${_this.customers}, total: ${_this.total}, matches: ${_this.matches}, matchesShown: ${_this.matchesShown}, query: ${_this.query}, filter: ${_this.filter}, isSearching: ${_this.isSearching}, isRefreshing: ${_this.isRefreshing}, nextPage: ${_this.nextPage}, failure: ${_this.failure}, savedAt: ${_this.savedAt})';
}


}

/// @nodoc
abstract mixin class $CustomerListStateCopyWith<$Res>  {
  factory $CustomerListStateCopyWith(CustomerListState value, $Res Function(CustomerListState) _then) = _$CustomerListStateCopyWithImpl;
@useResult
$Res call({
 CustomerListStatus status, List<Customer> customers, int total, List<Customer>? matches, int matchesShown, String query, CustomerFilter? filter, bool isSearching, bool isRefreshing, NextPageStatus nextPage, Failure? failure, DateTime? savedAt
});


$CustomerFilterCopyWith<$Res>? get filter;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CustomerListStateCopyWithImpl<$Res>
    implements $CustomerListStateCopyWith<$Res> {
  _$CustomerListStateCopyWithImpl(this._self, this._then);

  final CustomerListState _self;
  final $Res Function(CustomerListState) _then;

/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? customers = null,Object? total = null,Object? matches = freezed,Object? matchesShown = null,Object? query = null,Object? filter = freezed,Object? isSearching = null,Object? isRefreshing = null,Object? nextPage = null,Object? failure = freezed,Object? savedAt = freezed,}) {
  return _then(CustomerListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CustomerListStatus,customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,matches: freezed == matches ? _self.matches : matches // ignore: cast_nullable_to_non_nullable
as List<Customer>?,matchesShown: null == matchesShown ? _self.matchesShown : matchesShown // ignore: cast_nullable_to_non_nullable
as int,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CustomerFilter?,isSearching: null == isSearching ? _self.isSearching : isSearching // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as NextPageStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $CustomerFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerListState].
extension CustomerListStatePatterns on CustomerListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerListState value)  $default,){
final _that = this;
switch (_that) {
case _CustomerListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerListState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CustomerListStatus status,  List<Customer> customers,  int total,  List<Customer>? matches,  int matchesShown,  String query,  CustomerFilter? filter,  bool isSearching,  bool isRefreshing,  NextPageStatus nextPage,  Failure? failure,  DateTime? savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerListState() when $default != null:
return $default(_that.status,_that.customers,_that.total,_that.matches,_that.matchesShown,_that.query,_that.filter,_that.isSearching,_that.isRefreshing,_that.nextPage,_that.failure,_that.savedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CustomerListStatus status,  List<Customer> customers,  int total,  List<Customer>? matches,  int matchesShown,  String query,  CustomerFilter? filter,  bool isSearching,  bool isRefreshing,  NextPageStatus nextPage,  Failure? failure,  DateTime? savedAt)  $default,) {final _that = this;
switch (_that) {
case _CustomerListState():
return $default(_that.status,_that.customers,_that.total,_that.matches,_that.matchesShown,_that.query,_that.filter,_that.isSearching,_that.isRefreshing,_that.nextPage,_that.failure,_that.savedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CustomerListStatus status,  List<Customer> customers,  int total,  List<Customer>? matches,  int matchesShown,  String query,  CustomerFilter? filter,  bool isSearching,  bool isRefreshing,  NextPageStatus nextPage,  Failure? failure,  DateTime? savedAt)?  $default,) {final _that = this;
switch (_that) {
case _CustomerListState() when $default != null:
return $default(_that.status,_that.customers,_that.total,_that.matches,_that.matchesShown,_that.query,_that.filter,_that.isSearching,_that.isRefreshing,_that.nextPage,_that.failure,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerListState extends CustomerListState {
  const _CustomerListState({this.status = CustomerListStatus.loading,  List<Customer> customers = const <Customer>[], this.total = 0,  List<Customer>? matches, this.matchesShown = 0, this.query = '', this.filter, this.isSearching = false, this.isRefreshing = false, this.nextPage = NextPageStatus.idle, this.failure, this.savedAt}): _customers = customers,_matches = matches,super._();
  

@override@JsonKey() final  CustomerListStatus status;
/// Pages of the full list loaded so far. Kept during a search, so clearing
/// it brings the list back without a request.
 final  List<Customer> _customers;
/// Pages of the full list loaded so far. Kept during a search, so clearing
/// it brings the list back without a request.
@override@JsonKey() List<Customer> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

/// How many customers exist on the server.
@override@JsonKey() final  int total;
/// Every result of the current search or filter; null when showing the full
/// list.
 final  List<Customer>? _matches;
/// Every result of the current search or filter; null when showing the full
/// list.
@override List<Customer>? get matches {
  final value = _matches;
  if (value == null) return null;
  if (_matches is EqualUnmodifiableListView) return _matches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// How many of [matches] are on screen.
@override@JsonKey() final  int matchesShown;
@override@JsonKey() final  String query;
@override final  CustomerFilter? filter;
@override@JsonKey() final  bool isSearching;
@override@JsonKey() final  bool isRefreshing;
@override@JsonKey() final  NextPageStatus nextPage;
/// Why the last load failed. With [CustomerListStatus.ready] the list is
/// still usable and this only needs a short message.
@override final  Failure? failure;
/// Set while showing the list saved on the device, because we are offline.
@override final  DateTime? savedAt;

/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerListStateCopyWith<_CustomerListState> get copyWith => __$CustomerListStateCopyWithImpl<_CustomerListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.customers, _customers)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.matches, _matches)&&(identical(other.matchesShown, matchesShown) || other.matchesShown == matchesShown)&&(identical(other.query, query) || other.query == query)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.isSearching, isSearching) || other.isSearching == isSearching)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_customers),total,const DeepCollectionEquality().hash(_matches),matchesShown,query,filter,isSearching,isRefreshing,nextPage,failure,savedAt);
}

@override
String toString() {
    return 'CustomerListState(status: $status, customers: $customers, total: $total, matches: $matches, matchesShown: $matchesShown, query: $query, filter: $filter, isSearching: $isSearching, isRefreshing: $isRefreshing, nextPage: $nextPage, failure: $failure, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$CustomerListStateCopyWith<$Res> implements $CustomerListStateCopyWith<$Res> {
  factory _$CustomerListStateCopyWith(_CustomerListState value, $Res Function(_CustomerListState) _then) = __$CustomerListStateCopyWithImpl;
@override @useResult
$Res call({
 CustomerListStatus status, List<Customer> customers, int total, List<Customer>? matches, int matchesShown, String query, CustomerFilter? filter, bool isSearching, bool isRefreshing, NextPageStatus nextPage, Failure? failure, DateTime? savedAt
});


@override $CustomerFilterCopyWith<$Res>? get filter;@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$CustomerListStateCopyWithImpl<$Res>
    implements _$CustomerListStateCopyWith<$Res> {
  __$CustomerListStateCopyWithImpl(this._self, this._then);

  final _CustomerListState _self;
  final $Res Function(_CustomerListState) _then;

/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? customers = null,Object? total = null,Object? matches = freezed,Object? matchesShown = null,Object? query = null,Object? filter = freezed,Object? isSearching = null,Object? isRefreshing = null,Object? nextPage = null,Object? failure = freezed,Object? savedAt = freezed,}) {
  return _then(_CustomerListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CustomerListStatus,customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<Customer>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,matches: freezed == matches ? _self._matches : matches // ignore: cast_nullable_to_non_nullable
as List<Customer>?,matchesShown: null == matchesShown ? _self.matchesShown : matchesShown // ignore: cast_nullable_to_non_nullable
as int,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CustomerFilter?,isSearching: null == isSearching ? _self.isSearching : isSearching // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as NextPageStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $CustomerFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of CustomerListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
