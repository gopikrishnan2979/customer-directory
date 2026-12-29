import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer.dart';

part 'customer_filter.freezed.dart';

/// A property that customers can be grouped and filtered by.
enum CustomerDimension {
  seniority('Seniority'),
  department('Department'),
  company('Company'),
  city('City');

  const CustomerDimension(this.label);

  final String label;

  String valueOf(Customer customer) => switch (this) {
    seniority => customer.seniority.label,
    department => customer.department,
    company => customer.companyName,
    city => customer.city,
  };
}

/// Keeps only customers whose [dimension] equals [value].
@freezed
abstract class CustomerFilter with _$CustomerFilter {
  const CustomerFilter._();

  const factory CustomerFilter({required CustomerDimension dimension, required String value}) =
      _CustomerFilter;

  String get label => '${dimension.label}: $value';

  bool matches(Customer customer) => dimension.valueOf(customer) == value;
}
