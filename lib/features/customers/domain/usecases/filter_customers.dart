import '../../../../core/error/result.dart';
import '../entities/customer.dart';
import '../entities/customer_filter.dart';
import '../repositories/customer_repository.dart';

/// Every customer that matches a [CustomerFilter].
class FilterCustomers {
  const FilterCustomers(this._repository);

  final CustomerRepository _repository;

  Future<Result<List<Customer>>> call(CustomerFilter filter, {bool refresh = false}) async =>
      switch (await _repository.getAll(refresh: refresh)) {
        Success(:final data) => Result.success(data.where(filter.matches).toList()),
        Failed(:final failure) => Result.failure(failure),
      };
}
