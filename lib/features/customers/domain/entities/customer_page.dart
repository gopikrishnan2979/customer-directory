import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer.dart';

part 'customer_page.freezed.dart';

/// One page of the full list. [total] counts every customer on the server.
@freezed
abstract class CustomerPage with _$CustomerPage {
  const factory CustomerPage({required List<Customer> customers, required int total}) =
      _CustomerPage;
}
