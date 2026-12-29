import 'package:customer_directory/features/customers/domain/entities/customer_filter.dart';
import 'package:customer_directory/features/insights/domain/customer_insights.dart';
import 'package:customer_directory/features/insights/presentation/widgets/tally_bars.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  test('counts the largest first, ties A to Z, and skips missing values', () {
    final insights = CustomerInsights.from([
      customer(1, city: 'Seattle'),
      customer(2, city: 'Dallas'),
      customer(3, city: 'Phoenix'),
      customer(4, city: 'Phoenix'),
      customer(5, city: ''),
    ]);

    expect(insights.customerCount, 5);
    expect(insights.of(CustomerDimension.city), [
      (label: 'Phoenix', count: 2),
      (label: 'Dallas', count: 1),
      (label: 'Seattle', count: 1),
    ]);
  });

  test('always lists seniority from C-level to staff', () {
    final insights = CustomerInsights.from([customer(1), customer(2, jobTitle: 'Chief of Staff')]);

    expect(insights.of(CustomerDimension.seniority), [
      (label: 'C-level', count: 1),
      (label: 'Managers', count: 0),
      (label: 'Staff', count: 1),
    ]);
  });

  test('sums up the companies that are not listed', () {
    expect(
      describeRest([(label: 'A', count: 3), (label: 'B', count: 1)]),
      'The other 2 companies have 1 to 3 customers each.',
    );
    expect(
      describeRest([(label: 'A', count: 1), (label: 'B', count: 1)]),
      'The other 2 companies have 1 customer each.',
    );
    expect(describeRest([(label: 'A', count: 2)]), 'One other company has 2 customers.');
  });
}
