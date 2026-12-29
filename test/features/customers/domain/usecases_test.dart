import 'package:customer_directory/core/error/failure.dart';
import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/domain/entities/customer.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_filter.dart';
import 'package:customer_directory/features/customers/domain/entities/seniority.dart';
import 'package:customer_directory/features/customers/domain/usecases/filter_customers.dart';
import 'package:customer_directory/features/customers/domain/usecases/search_customers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockCustomerRepository repository;

  setUp(() => repository = MockCustomerRepository());

  group('SearchCustomers', () {
    late SearchCustomers search;

    final emily = customer(1, firstName: 'Emily', lastName: 'Johnson', department: 'Legal');
    final emilyBrown = customer(2, firstName: 'Emily', lastName: 'Brown');

    setUp(() => search = SearchCustomers(repository));

    test('sends the first word and matches the full text on the device', () async {
      when(() => repository.search('emily'))
          .thenAnswer((_) async => Result.success([emily, emilyBrown]));

      expect(await search('  Emily   JOHNSON '), Result.success([emily]));
      verify(() => repository.search('emily')).called(1);
    });

    test('drops customers that matched only by email', () async {
      when(() => repository.search('com')).thenAnswer((_) async => Result.success([emily]));

      expect(await search('com'), const Result.success(<Customer>[]));
    });

    test('keeps only customers inside the filter', () async {
      when(() => repository.search('emily'))
          .thenAnswer((_) async => Result.success([emily, emilyBrown]));
      const legal = CustomerFilter(dimension: CustomerDimension.department, value: 'Legal');

      expect(await search('emily', filter: legal), Result.success([emily]));
    });

    test('passes a failure on', () async {
      when(() => repository.search('emily'))
          .thenAnswer((_) async => const Result.failure(Failure.offline()));

      expect(await search('emily'), isA<Failed<Object?>>());
    });
  });

  test('FilterCustomers keeps matching customers', () async {
    final chief = customer(1, jobTitle: 'Chief Executive Officer');
    when(() => repository.getAll(refresh: false))
        .thenAnswer((_) async => Result.success([chief, customer(2)]));

    final result = await FilterCustomers(repository)(
      const CustomerFilter(dimension: CustomerDimension.seniority, value: 'C-level'),
    );

    expect(result, Result.success([chief]));
  });

  test('seniority comes from the job title', () {
    expect(Seniority.fromJobTitle('Chief Sales Officer'), Seniority.cLevel);
    expect(Seniority.fromJobTitle('Sales Manager'), Seniority.manager);
    expect(Seniority.fromJobTitle('Management Trainee'), Seniority.staff);
    expect(Seniority.fromJobTitle(''), Seniority.staff);
  });
}
