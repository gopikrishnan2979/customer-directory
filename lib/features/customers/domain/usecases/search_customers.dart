import '../../../../core/error/result.dart';
import '../entities/customer.dart';
import '../entities/customer_filter.dart';
import '../repositories/customer_repository.dart';

/// Finds customers by name, optionally within a [CustomerFilter].
///
/// The API can't do this alone:
/// * it finds nothing for a full name ("emily johnson"), so only the first word
///   is sent;
/// * it also matches email addresses, so "com" returns everyone.
///
/// The full text is therefore matched against the name here.
class SearchCustomers {
  const SearchCustomers(this._repository);

  final CustomerRepository _repository;

  Future<Result<List<Customer>>> call(String query, {CustomerFilter? filter}) async {
    final words = query.trim().toLowerCase().split(RegExp(r'\s+'));
    final text = words.join(' ');

    return switch (await _repository.search(words.first)) {
      Success(:final data) => Result.success([
        for (final customer in data)
          if (customer.fullName.toLowerCase().contains(text) &&
              (filter == null || filter.matches(customer)))
            customer,
      ]),
      Failed(:final failure) => Result.failure(failure),
    };
  }
}
