import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer.dart';

part 'customer_detail.freezed.dart';

@freezed
abstract class CustomerDetail with _$CustomerDetail {
  const factory CustomerDetail({
    required Customer customer,
    @Default('') String phone,

    /// Street, city line and country. Empty when there is no address.
    @Default(<String>[]) List<String> addressLines,
  }) = _CustomerDetail;
}
