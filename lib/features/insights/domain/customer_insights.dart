import 'package:freezed_annotation/freezed_annotation.dart';

import '../../customers/domain/entities/customer.dart';
import '../../customers/domain/entities/customer_filter.dart';
import '../../customers/domain/entities/seniority.dart';

part 'customer_insights.freezed.dart';

/// How many customers share one value, such as 23 in "Legal".
typedef Tally = ({String label, int count});

@freezed
abstract class CustomerInsights with _$CustomerInsights {
  const CustomerInsights._();

  const factory CustomerInsights({
    required int customerCount,
    required Map<CustomerDimension, List<Tally>> tallies,
  }) = _CustomerInsights;

  factory CustomerInsights.from(List<Customer> customers) => CustomerInsights(
    customerCount: customers.length,
    tallies: {
      for (final dimension in CustomerDimension.values)
        dimension: dimension == CustomerDimension.seniority
            ? _seniorityTallies(customers)
            : _tally(customers, dimension),
    },
  );

  List<Tally> of(CustomerDimension dimension) => tallies[dimension] ?? const [];

  /// Always C-level, Managers, Staff, even when one of them is 0.
  static List<Tally> _seniorityTallies(List<Customer> customers) => [
    for (final level in Seniority.values)
      (label: level.label, count: customers.where((c) => c.seniority == level).length),
  ];

  /// Largest first, ties A to Z. Customers without a value are left out.
  static List<Tally> _tally(List<Customer> customers, CustomerDimension dimension) {
    final counts = <String, int>{};
    for (final customer in customers) {
      final value = dimension.valueOf(customer);
      if (value.isNotEmpty) counts[value] = (counts[value] ?? 0) + 1;
    }
    return [for (final MapEntry(:key, :value) in counts.entries) (label: key, count: value)]
      ..sort((a, b) {
        final byCount = b.count.compareTo(a.count);
        return byCount != 0 ? byCount : a.label.compareTo(b.label);
      });
  }
}
