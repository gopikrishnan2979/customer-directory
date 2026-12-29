part of 'customer_list_bloc.dart';

enum CustomerListStatus { loading, ready, failure }

enum NextPageStatus { idle, loading, failed }

/// One class rather than a union, because these overlap: the list stays on
/// screen during a refresh, a search, a failed next page and while offline.
@freezed
abstract class CustomerListState with _$CustomerListState {
  const CustomerListState._();

  const factory CustomerListState({
    @Default(CustomerListStatus.loading) CustomerListStatus status,

    /// Pages of the full list loaded so far. Kept during a search, so clearing
    /// it brings the list back without a request.
    @Default(<Customer>[]) List<Customer> customers,

    /// How many customers exist on the server.
    @Default(0) int total,

    /// Every result of the current search or filter; null when showing the full
    /// list.
    List<Customer>? matches,

    /// How many of [matches] are on screen.
    @Default(0) int matchesShown,
    @Default('') String query,
    CustomerFilter? filter,
    @Default(false) bool isSearching,
    @Default(false) bool isRefreshing,
    @Default(NextPageStatus.idle) NextPageStatus nextPage,

    /// Why the last load failed. With [CustomerListStatus.ready] the list is
    /// still usable and this only needs a short message.
    Failure? failure,

    /// Set while showing the list saved on the device, because we are offline.
    DateTime? savedAt,
  }) = _CustomerListState;

  /// The customers to draw.
  List<Customer> get visible => matches?.take(matchesShown).toList() ?? customers;

  /// How many customers the current view has in all.
  int get visibleTotal => matches?.length ?? total;

  bool get hasMore => matches == null ? customers.length < total : matchesShown < matches!.length;

  /// Showing the full list, with no search or filter chosen.
  bool get isBrowsing => query.isEmpty && filter == null;
}
