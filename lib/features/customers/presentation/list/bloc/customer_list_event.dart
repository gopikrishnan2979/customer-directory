part of 'customer_list_bloc.dart';

@freezed
sealed class CustomerListEvent with _$CustomerListEvent {
  /// First load, and Retry after a failure.
  const factory CustomerListEvent.loadRequested() = CustomerListLoadRequested;

  /// Pull to refresh. The current cards stay until the new ones arrive.
  const factory CustomerListEvent.refreshRequested() = CustomerListRefreshRequested;

  const factory CustomerListEvent.nextPageRequested() = CustomerListNextPageRequested;

  const factory CustomerListEvent.queryChanged(String query) = CustomerListQueryChanged;

  /// Shows only customers matching [filter], replacing any search. Null clears
  /// the filter and keeps the search.
  const factory CustomerListEvent.filterChanged(CustomerFilter? filter) = CustomerListFilterChanged;
}
