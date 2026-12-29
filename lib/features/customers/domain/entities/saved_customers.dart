import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer.dart';

part 'saved_customers.freezed.dart';

/// The last list that loaded, kept on the device for offline use.
@freezed
abstract class SavedCustomers with _$SavedCustomers {
  const factory SavedCustomers({
    required List<Customer> customers,
    required int total,
    required DateTime savedAt,
  }) = _SavedCustomers;
}
