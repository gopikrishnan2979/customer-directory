import 'package:freezed_annotation/freezed_annotation.dart';

import 'seniority.dart';

part 'customer.freezed.dart';

/// A customer as shown in the list. Missing text is an empty string; the UI
/// decides what to show in its place.
@freezed
abstract class Customer with _$Customer {
  const Customer._();

  const factory Customer({
    required int id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String imageUrl,
    @Default('') String companyName,
    @Default('') String department,
    @Default('') String jobTitle,
    @Default('') String city,
  }) = _Customer;

  String get fullName => '$firstName $lastName'.trim();

  String get initials => [
    firstName,
    lastName,
  ].where((name) => name.isNotEmpty).map((name) => name[0].toUpperCase()).join();

  Seniority get seniority => Seniority.fromJobTitle(jobTitle);
}
