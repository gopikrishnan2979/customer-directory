import '../../../../core/error/result.dart';
import '../entities/customer.dart';
import '../entities/customer_detail.dart';
import '../entities/customer_page.dart';
import '../entities/saved_customers.dart';

/// Where customers come from. The domain and presentation layers know only this
/// interface, which is also what tests replace.
abstract interface class CustomerRepository {
  static const pageSize = 20;

  /// Loads [pageSize] customers and saves the list so far for offline use.
  Future<Result<CustomerPage>> getPage({required int skip});

  /// Every customer the search API returns for [term]. The API also matches
  /// email addresses, so callers must still check the name.
  Future<Result<List<Customer>>> search(String term);

  /// Every customer, for grouping and filtering. Loaded once, then reused until
  /// [refresh] is true. Falls back to the saved copy when offline.
  Future<Result<List<Customer>>> getAll({bool refresh = false});

  Future<Result<CustomerDetail>> getDetail(int id);

  /// The list saved by [getPage], or null if nothing usable was saved.
  Future<SavedCustomers?> getSavedList();
}
