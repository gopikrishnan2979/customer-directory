import '../../../core/error/result.dart';
import '../../customers/domain/repositories/customer_repository.dart';
import 'customer_insights.dart';

class GetCustomerInsights {
  const GetCustomerInsights(this._repository);

  final CustomerRepository _repository;

  Future<Result<CustomerInsights>> call({bool refresh = false}) async =>
      switch (await _repository.getAll(refresh: refresh)) {
        Success(:final data) => Result.success(CustomerInsights.from(data)),
        Failed(:final failure) => Result.failure(failure),
      };
}
