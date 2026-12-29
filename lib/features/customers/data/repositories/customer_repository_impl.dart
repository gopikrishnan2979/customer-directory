import '../../../../core/error/result.dart';
import '../../../../core/network/failure_mapper.dart';
import '../../domain/entities/customer.dart';
import '../../domain/entities/customer_detail.dart';
import '../../domain/entities/customer_page.dart';
import '../../domain/entities/saved_customers.dart';
import '../../domain/repositories/customer_repository.dart';
import '../dtos/customer_dto.dart';
import '../dtos/saved_customers_dto.dart';
import '../sources/customer_local_source.dart';
import '../sources/customer_remote_source.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  CustomerRepositoryImpl({required this._remote, required this._local, this._now = DateTime.now});

  final CustomerRemoteSource _remote;
  final CustomerLocalSource _local;
  final DateTime Function() _now;

  List<Customer>? _all;
  Future<Result<List<Customer>>>? _allRequest;

  @override
  Future<Result<CustomerPage>> getPage({required int skip}) => _guard(() async {
    final reply = await _remote.getCustomers(limit: CustomerRepository.pageSize, skip: skip);
    await _saveListSoFar(reply, skip: skip);
    return CustomerPage(customers: _toCustomers(reply.users), total: reply.total);
  });

  @override
  Future<Result<List<Customer>>> search(String term) =>
      _guard(() async => _toCustomers((await _remote.search(term)).users));

  @override
  Future<Result<List<Customer>>> getAll({bool refresh = false}) async {
    final loaded = _all;
    if (loaded != null && !refresh) return Result.success(loaded);

    // The list and the insights can ask at the same time; they share a request.
    return _allRequest ??= _loadAll().whenComplete(() => _allRequest = null);
  }

  @override
  Future<Result<CustomerDetail>> getDetail(int id) =>
      _guard(() async => (await _remote.getCustomer(id)).toDetail());

  @override
  Future<SavedCustomers?> getSavedList() async {
    final saved = await _local.read(SavedCustomersSlot.list);
    if (saved == null || saved.customers.isEmpty) return null;
    return SavedCustomers(
      customers: _toCustomers(saved.customers),
      total: saved.total,
      savedAt: saved.savedAt,
    );
  }

  Future<Result<List<Customer>>> _loadAll() async {
    final result = await _guard(() async {
      final reply = await _remote.getCustomers(limit: 0);
      await _local.write(SavedCustomersSlot.all, _toSaved(reply.users, reply.total));
      return _toCustomers(reply.users);
    });

    switch (result) {
      case Success(:final data):
        _all = data;
        return result;
      case Failed(:final failure) when failure.isConnectionProblem:
        // Not kept in memory, so the next call tries the network again.
        final saved = await _local.read(SavedCustomersSlot.all);
        return saved == null ? result : Result.success(_toCustomers(saved.customers));
      case Failed():
        return result;
    }
  }

  /// The first page starts a new saved list; later pages extend it.
  Future<void> _saveListSoFar(CustomerListDto page, {required int skip}) async {
    var customers = page.users;
    if (skip > 0) {
      final saved = await _local.read(SavedCustomersSlot.list);
      if (saved == null || saved.customers.length != skip) return;
      customers = [...saved.customers, ...page.users];
    }
    await _local.write(SavedCustomersSlot.list, _toSaved(customers, page.total));
  }

  SavedCustomersDto _toSaved(List<CustomerDto> customers, int total) =>
      SavedCustomersDto(customers: customers, total: total, savedAt: _now());

  List<Customer> _toCustomers(List<CustomerDto> dtos) => [for (final dto in dtos) dto.toCustomer()];

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Result.success(await call());
    } on Exception catch (exception) {
      return Result.failure(mapExceptionToFailure(exception));
    }
  }
}
