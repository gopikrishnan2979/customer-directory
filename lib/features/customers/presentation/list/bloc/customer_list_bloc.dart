import 'dart:math';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/error/result.dart';
import '../../../domain/entities/customer.dart';
import '../../../domain/entities/customer_filter.dart';
import '../../../domain/repositories/customer_repository.dart';
import '../../../domain/usecases/filter_customers.dart';
import '../../../domain/usecases/search_customers.dart';

part 'customer_list_bloc.freezed.dart';
part 'customer_list_event.dart';
part 'customer_list_state.dart';

class CustomerListBloc extends Bloc<CustomerListEvent, CustomerListState> {
  CustomerListBloc({
    required this._repository,
    required this._searchCustomers,
    required this._filterCustomers,
  }) : super(const CustomerListState()) {
    on<CustomerListLoadRequested>((event, emit) => _load(emit));
    on<CustomerListRefreshRequested>((event, emit) => _load(emit, refresh: true));
    on<CustomerListNextPageRequested>(_onNextPageRequested);
    // restartable: a new keystroke cancels the wait, and the reply, of the last.
    on<CustomerListQueryChanged>(_onQueryChanged, transformer: restartable());
    on<CustomerListFilterChanged>(_onFilterChanged);
  }

  static const searchDelay = Duration(milliseconds: 400);

  final CustomerRepository _repository;
  final SearchCustomers _searchCustomers;
  final FilterCustomers _filterCustomers;

  /// Goes up each time the view is reloaded. A transformer only orders events of
  /// one type, so this is what stops a slow reply of one type (say, a next page)
  /// from landing in a view that another type (a search) has since replaced.
  int _currentLoad = 0;

  Future<void> _onQueryChanged(
    CustomerListQueryChanged event,
    Emitter<CustomerListState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isNotEmpty) {
      await Future<void>.delayed(searchDelay);
      if (emit.isDone) return;
    }
    final isShown = state.status == CustomerListStatus.ready && !state.isSearching;
    if (query == state.query && isShown) return;

    await _showView(emit, query: query, filter: state.filter);
  }

  Future<void> _onFilterChanged(CustomerListFilterChanged event, Emitter<CustomerListState> emit) =>
      _showView(emit, query: event.filter == null ? state.query : '', filter: event.filter);

  Future<void> _showView(
    Emitter<CustomerListState> emit, {
    required String query,
    required CustomerFilter? filter,
  }) async {
    emit(state.copyWith(query: query, filter: filter));

    if (state.isBrowsing && state.customers.isNotEmpty) {
      _currentLoad++;
      emit(
        state.copyWith(
          status: CustomerListStatus.ready,
          matches: null,
          matchesShown: 0,
          isSearching: false,
          isRefreshing: false,
          nextPage: NextPageStatus.idle,
          failure: null,
        ),
      );
      return;
    }
    await _load(emit);
  }

  /// Loads whatever the query and filter ask for, from the start.
  Future<void> _load(Emitter<CustomerListState> emit, {bool refresh = false}) async {
    final load = ++_currentLoad;
    final keepsCards = state.status == CustomerListStatus.ready && state.visible.isNotEmpty;
    emit(
      state.copyWith(
        status: keepsCards ? CustomerListStatus.ready : CustomerListStatus.loading,
        isSearching: !state.isBrowsing && !refresh,
        isRefreshing: refresh,
        nextPage: NextPageStatus.idle,
        failure: null,
      ),
    );

    final next = state.isBrowsing ? await _loadFirstPage() : await _loadMatches(refresh: refresh);
    if (load != _currentLoad) return;
    emit(next.copyWith(isSearching: false, isRefreshing: false));
  }

  Future<CustomerListState> _loadFirstPage() async {
    switch (await _repository.getPage(skip: 0)) {
      case Success(:final data):
        return state.copyWith(
          status: CustomerListStatus.ready,
          customers: data.customers,
          total: data.total,
          matches: null,
          savedAt: null,
        );
      case Failed(:final failure):
        final saved = failure.isConnectionProblem ? await _repository.getSavedList() : null;
        if (saved != null) {
          final showsCards = state.customers.isNotEmpty;
          return state.copyWith(
            status: CustomerListStatus.ready,
            customers: showsCards ? state.customers : saved.customers,
            total: showsCards ? state.total : saved.total,
            matches: null,
            savedAt: saved.savedAt,
          );
        }
        return state.copyWith(
          status: state.customers.isEmpty ? CustomerListStatus.failure : CustomerListStatus.ready,
          matches: null,
          failure: failure,
        );
    }
  }

  Future<CustomerListState> _loadMatches({required bool refresh}) async {
    final CustomerListState(:query, :filter) = state;
    final result = query.isEmpty
        ? await _filterCustomers(filter!, refresh: refresh)
        : await _searchCustomers(query, filter: filter);

    return switch (result) {
      Success(:final data) => state.copyWith(
        status: CustomerListStatus.ready,
        matches: data,
        matchesShown: min(data.length, CustomerRepository.pageSize),
      ),
      // A failed refresh keeps the results; a failed search has none to keep.
      Failed(:final failure) when refresh && state.matches != null => state.copyWith(
        status: CustomerListStatus.ready,
        failure: failure,
      ),
      Failed(:final failure) => state.copyWith(
        status: CustomerListStatus.failure,
        matches: null,
        failure: failure,
      ),
    };
  }

  Future<void> _onNextPageRequested(
    CustomerListNextPageRequested event,
    Emitter<CustomerListState> emit,
  ) async {
    final isBusy = state.isSearching || state.isRefreshing;
    if (state.status != CustomerListStatus.ready || !state.hasMore || isBusy) return;
    if (state.nextPage == NextPageStatus.loading) return;

    // Search and filter results are already here in full; show 20 more.
    if (state.matches case final matches?) {
      final shown = min(state.matchesShown + CustomerRepository.pageSize, matches.length);
      emit(state.copyWith(matchesShown: shown));
      return;
    }

    final load = _currentLoad;
    emit(state.copyWith(nextPage: NextPageStatus.loading));
    final result = await _repository.getPage(skip: state.customers.length);
    if (load != _currentLoad) return;

    switch (result) {
      case Success(:final data):
        final customers = [...state.customers, ...data.customers];
        emit(
          state.copyWith(
            customers: customers,
            // An empty page means the end, whatever the total says.
            total: data.customers.isEmpty ? customers.length : data.total,
            nextPage: NextPageStatus.idle,
            savedAt: null,
          ),
        );
      case Failed():
        emit(state.copyWith(nextPage: NextPageStatus.failed));
    }
  }
}
