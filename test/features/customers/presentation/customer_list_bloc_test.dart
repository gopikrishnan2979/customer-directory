import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:customer_directory/core/error/failure.dart';
import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/domain/entities/customer.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_filter.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_page.dart';
import 'package:customer_directory/features/customers/domain/entities/saved_customers.dart';
import 'package:customer_directory/features/customers/domain/usecases/filter_customers.dart';
import 'package:customer_directory/features/customers/domain/usecases/search_customers.dart';
import 'package:customer_directory/features/customers/presentation/list/bloc/customer_list_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockCustomerRepository repository;

  const load = CustomerListEvent.loadRequested();
  const refresh = CustomerListEvent.refreshRequested();
  const nextPage = CustomerListEvent.nextPageRequested();
  const type = CustomerListEvent.queryChanged;
  const legal = CustomerFilter(dimension: CustomerDimension.department, value: 'Legal');
  const offline = Failure.offline();

  final firstPage = customers(1, 21);
  final browsing = CustomerListState(
    status: CustomerListStatus.ready,
    customers: firstPage,
    total: 45,
  );
  final john = customer(90, firstName: 'John', lastName: 'Doe');

  /// Long enough for the search delay to pass.
  const typingPause = Duration(milliseconds: 450);

  CustomerListBloc createBloc() => CustomerListBloc(
    repository: repository,
    searchCustomers: SearchCustomers(repository),
    filterCustomers: FilterCustomers(repository),
  );

  void answerPage(int skip, FutureOr<Result<CustomerPage>> result) =>
      when(() => repository.getPage(skip: skip)).thenAnswer((_) async => result);

  void answerSearch(String term, FutureOr<Result<List<Customer>>> result) =>
      when(() => repository.search(term)).thenAnswer((_) async => result);

  setUp(() {
    repository = MockCustomerRepository();
    when(() => repository.getSavedList()).thenAnswer((_) async => null);
  });

  group('loading', () {
    blocTest(
      'shows the first page',
      setUp: () => answerPage(0, page(firstPage)),
      build: createBloc,
      act: (bloc) => bloc.add(load),
      skip: 1, // The loading state.
      expect: () => [browsing],
    );

    blocTest(
      'fails when offline with nothing saved',
      setUp: () => answerPage(0, const Result.failure(offline)),
      build: createBloc,
      act: (bloc) => bloc.add(load),
      skip: 1, // The loading state.
      expect: () => [const CustomerListState(status: CustomerListStatus.failure, failure: offline)],
    );

    final savedAt = DateTime(2026, 12, 28, 9, 42);
    blocTest(
      'shows the saved list when offline',
      setUp: () {
        answerPage(0, const Result.failure(offline));
        when(() => repository.getSavedList()).thenAnswer(
          (_) async => SavedCustomers(customers: firstPage, total: 45, savedAt: savedAt),
        );
      },
      build: createBloc,
      act: (bloc) => bloc.add(load),
      skip: 1, // The loading state.
      expect: () => [browsing.copyWith(savedAt: savedAt)],
    );

    blocTest(
      'does not hide a server error behind the saved list',
      setUp: () => answerPage(0, const Result.failure(Failure.server(statusCode: 500))),
      build: createBloc,
      act: (bloc) => bloc.add(load),
      verify: (bloc) {
        expect(bloc.state.status, CustomerListStatus.failure);
        verifyNever(() => repository.getSavedList());
      },
    );
  });

  group('refresh', () {
    blocTest(
      'keeps the cards until new ones arrive',
      setUp: () => answerPage(0, page(customers(1, 6), total: 5)),
      build: createBloc,
      seed: () => browsing,
      act: (bloc) => bloc.add(refresh),
      expect: () => [
        browsing.copyWith(isRefreshing: true),
        browsing.copyWith(customers: customers(1, 6), total: 5),
      ],
    );

    blocTest(
      'keeps the cards when it fails',
      setUp: () => answerPage(0, const Result.failure(Failure.server())),
      build: createBloc,
      seed: () => browsing,
      act: (bloc) => bloc.add(refresh),
      skip: 1,
      expect: () => [browsing.copyWith(failure: const Failure.server())],
    );
  });

  group('next page', () {
    blocTest(
      'is added to the list, with one request at a time',
      setUp: () => answerPage(
        20,
        Future.delayed(const Duration(milliseconds: 20), () => page(customers(21, 41))),
      ),
      build: createBloc,
      seed: () => browsing,
      act: (bloc) => bloc
        ..add(nextPage)
        ..add(nextPage),
      wait: const Duration(milliseconds: 50),
      expect: () => [
        browsing.copyWith(nextPage: NextPageStatus.loading),
        browsing.copyWith(customers: customers(1, 41)),
      ],
      verify: (_) => verify(() => repository.getPage(skip: 20)).called(1),
    );

    blocTest(
      'keeps the list when it fails, and can be retried',
      setUp: () {
        var calls = 0;
        when(() => repository.getPage(skip: 20)).thenAnswer(
          (_) async => calls++ == 0 ? const Result.failure(offline) : page(customers(21, 41)),
        );
      },
      build: createBloc,
      seed: () => browsing,
      act: (bloc) async {
        bloc.add(nextPage);
        await bloc.stream.firstWhere((state) => state.nextPage == NextPageStatus.failed);
        bloc.add(nextPage);
      },
      expect: () => [
        browsing.copyWith(nextPage: NextPageStatus.loading),
        browsing.copyWith(nextPage: NextPageStatus.failed),
        browsing.copyWith(nextPage: NextPageStatus.loading),
        browsing.copyWith(customers: customers(1, 41)),
      ],
    );

    blocTest(
      'is not requested once everything is loaded',
      build: createBloc,
      seed: () => browsing.copyWith(total: 20),
      act: (bloc) => bloc.add(nextPage),
      expect: () => <CustomerListState>[],
    );
  });

  group('search', () {
    blocTest(
      'waits for a pause in typing and sends only the last text',
      setUp: () => answerSearch('john', Result.success([john])),
      build: createBloc,
      seed: () => browsing,
      act: (bloc) async {
        for (final text in ['j', 'jo', 'joh', 'john']) {
          bloc.add(type(text));
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
      },
      wait: typingPause,
      verify: (bloc) {
        expect(bloc.state.visible, [john]);
        verify(() => repository.search('john')).called(1);
        verifyNoMoreInteractions(repository);
      },
    );

    blocTest(
      'shows 20 results at a time',
      setUp: () => answerSearch('first', Result.success(customers(1, 31))),
      build: createBloc,
      seed: () => browsing,
      act: (bloc) async {
        bloc.add(type('first'));
        await bloc.stream.firstWhere((state) => state.matches != null);
        expect(bloc.state.visible, hasLength(20));
        bloc.add(nextPage);
      },
      wait: typingPause,
      verify: (bloc) {
        expect(bloc.state.visible, hasLength(30));
        expect(bloc.state.hasMore, isFalse);
      },
    );

    blocTest(
      'brings the full list back without a request when cleared',
      build: createBloc,
      seed: () => browsing.copyWith(query: 'john', matches: [john], matchesShown: 1),
      act: (bloc) => bloc.add(type('  ')),
      verify: (bloc) {
        expect(bloc.state, browsing);
        verifyZeroInteractions(repository);
      },
    );

    blocTest(
      'finishes when the user types on and then returns to the same text',
      setUp: () {
        when(() => repository.search('jo')).thenAnswer(
          (_) => Future.delayed(const Duration(milliseconds: 100), () => Result.success([john])),
        );
      },
      build: createBloc,
      seed: () => browsing,
      act: (bloc) async {
        bloc.add(type('jo'));
        await bloc.stream.firstWhere((state) => state.isSearching);
        bloc.add(type('joh'));
        await Future<void>.delayed(const Duration(milliseconds: 50));
        bloc.add(type('jo'));
      },
      wait: const Duration(milliseconds: 700),
      verify: (bloc) {
        expect(bloc.state.isSearching, isFalse);
        expect(bloc.state.visible, [john]);
      },
    );

    late Completer<Result<CustomerPage>> slowPage;
    blocTest(
      'ignores a next page that arrives after a search started',
      setUp: () {
        slowPage = Completer();
        answerPage(20, slowPage.future);
        answerSearch('john', Result.success([john]));
      },
      build: createBloc,
      seed: () => browsing,
      act: (bloc) async {
        bloc
          ..add(nextPage)
          ..add(type('john'));
        await bloc.stream.firstWhere((state) => state.matches != null);
        slowPage.complete(page(customers(21, 41)));
      },
      wait: typingPause,
      verify: (bloc) {
        expect(bloc.state.visible, [john]);
        expect(bloc.state.customers, firstPage);
        expect(bloc.state.nextPage, NextPageStatus.idle);
      },
    );
  });

  group('filter', () {
    final lawyer = customer(7, department: 'Legal');

    blocTest(
      'replaces the search and shows matching customers',
      setUp: () =>
          when(() => repository.getAll(refresh: false))
              .thenAnswer((_) async => Result.success([lawyer, customer(8)])),
      build: createBloc,
      seed: () => browsing.copyWith(query: 'john', matches: [john], matchesShown: 1),
      act: (bloc) => bloc.add(const CustomerListEvent.filterChanged(legal)),
      verify: (bloc) {
        expect(bloc.state.query, isEmpty);
        expect(bloc.state.visible, [lawyer]);
      },
    );

    blocTest(
      'returns to the full list when removed',
      build: createBloc,
      seed: () => browsing.copyWith(filter: legal, matches: [lawyer], matchesShown: 1),
      act: (bloc) => bloc.add(const CustomerListEvent.filterChanged(null)),
      verify: (bloc) => expect(bloc.state, browsing),
    );
  });
}
