import 'package:customer_directory/core/error/result.dart';
import 'package:customer_directory/features/customers/domain/entities/customer.dart';
import 'package:customer_directory/features/customers/domain/entities/customer_page.dart';
import 'package:customer_directory/features/customers/domain/repositories/customer_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockCustomerRepository extends Mock implements CustomerRepository {}

Customer customer(
  int id, {
  String firstName = 'First',
  String? lastName,
  String email = 'someone@x.dummyjson.com',
  String companyName = 'Acme',
  String department = 'Sales',
  String jobTitle = 'Accountant',
  String city = 'Phoenix',
}) => Customer(
  id: id,
  firstName: firstName,
  lastName: lastName ?? 'Last$id',
  email: email,
  companyName: companyName,
  department: department,
  jobTitle: jobTitle,
  city: city,
);

/// Customers with ids from [from] up to, not including, [to].
List<Customer> customers(int from, int to) => [for (var id = from; id < to; id++) customer(id)];

Result<CustomerPage> page(List<Customer> customers, {int total = 45}) =>
    Result.success(CustomerPage(customers: customers, total: total));
