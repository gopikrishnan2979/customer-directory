import 'package:bloc_test/bloc_test.dart';
import 'package:customer_directory/core/error/failure.dart';
import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_detail.dart';
import 'package:customer_directory/features/customers/presentation/detail/cubit/customer_detail_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockCustomerRepository repository;
  final detail = CustomerDetail(customer: customer(1), phone: '123');

  setUp(() => repository = MockCustomerRepository());

  CustomerDetailCubit createCubit() => CustomerDetailCubit(repository: repository, customerId: 1);

  blocTest(
    'can be retried after a failure',
    setUp: () {
      var calls = 0;
      when(() => repository.getDetail(1)).thenAnswer(
        (_) async =>
            calls++ == 0 ? const Result.failure(Failure.offline()) : Result.success(detail),
      );
    },
    build: createCubit,
    act: (cubit) async {
      await cubit.load();
      await cubit.load();
    },
    expect: () => [
      const CustomerDetailState.loading(),
      const CustomerDetailState.failed(Failure.offline()),
      const CustomerDetailState.loading(),
      CustomerDetailState.loaded(detail),
    ],
  );

  test('ignores a reply that arrives after the page closed', () async {
    when(() => repository.getDetail(1)).thenAnswer((_) async => Result.success(detail));
    final cubit = createCubit();

    final loading = cubit.load();
    await cubit.close();

    await expectLater(loading, completes);
  });
}
