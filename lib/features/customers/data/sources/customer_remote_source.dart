import 'package:dio/dio.dart';

import '../dtos/customer_dto.dart';

/// Calls the customer endpoints. Errors are thrown as they are; the repository
/// maps them.
class CustomerRemoteSource {
  const CustomerRemoteSource(this._dio);

  static const _listFields = 'firstName,lastName,email,image,company,address';
  static const _detailFields = '$_listFields,phone';

  final Dio _dio;

  /// A [limit] of 0 asks the API for everything.
  Future<CustomerListDto> getCustomers({required int limit, int skip = 0}) =>
      _getList('/users', {'limit': limit, 'skip': skip});

  Future<CustomerListDto> search(String term) => _getList('/users/search', {'q': term, 'limit': 0});

  Future<CustomerDto> getCustomer(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/users/$id',
      queryParameters: {'select': _detailFields},
    );
    return CustomerDto.fromJson(response.data ?? const {});
  }

  Future<CustomerListDto> _getList(String path, Map<String, dynamic> query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {...query, 'select': _listFields},
    );
    return CustomerListDto.fromJson(response.data ?? const {});
  }
}
