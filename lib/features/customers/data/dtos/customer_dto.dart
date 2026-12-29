import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/customer.dart';
import '../../domain/entities/customer_detail.dart';

part 'customer_dto.freezed.dart';
part 'customer_dto.g.dart';

/// The fields we ask the API for. Everything but the id may be missing.
///
/// The full API reply also holds passwords, bank details and SSNs. They are
/// never requested, so they never reach memory or the cache.
@freezed
abstract class CustomerDto with _$CustomerDto {
  const CustomerDto._();

  const factory CustomerDto({
    required int id,
    String? firstName,
    String? lastName,
    String? email,
    String? image,
    String? phone,
    AddressDto? address,
    CompanyDto? company,
  }) = _CustomerDto;

  factory CustomerDto.fromJson(Map<String, dynamic> json) => _$CustomerDtoFromJson(json);

  Customer toCustomer() => Customer(
    id: id,
    firstName: _clean(firstName),
    lastName: _clean(lastName),
    email: _clean(email),
    imageUrl: _clean(image),
    companyName: _clean(company?.name),
    department: _clean(company?.department),
    jobTitle: _clean(company?.title),
    city: _clean(address?.city),
  );

  CustomerDetail toDetail() => CustomerDetail(
    customer: toCustomer(),
    phone: _clean(phone),
    addressLines: address?.toLines() ?? const [],
  );
}

@freezed
abstract class AddressDto with _$AddressDto {
  const AddressDto._();

  const factory AddressDto({
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? country,
  }) = _AddressDto;

  factory AddressDto.fromJson(Map<String, dynamic> json) => _$AddressDtoFromJson(json);

  /// "626 Main Street", "Phoenix, Mississippi 29112", "United States".
  List<String> toLines() {
    final region = [_clean(state), _clean(postalCode)].where((part) => part.isNotEmpty).join(' ');
    final cityLine = [_clean(city), region].where((part) => part.isNotEmpty).join(', ');
    return [_clean(address), cityLine, _clean(country)].where((line) => line.isNotEmpty).toList();
  }
}

@freezed
abstract class CompanyDto with _$CompanyDto {
  const factory CompanyDto({String? name, String? department, String? title}) = _CompanyDto;

  factory CompanyDto.fromJson(Map<String, dynamic> json) => _$CompanyDtoFromJson(json);
}

/// The reply of both the list and the search endpoints.
@freezed
abstract class CustomerListDto with _$CustomerListDto {
  const factory CustomerListDto({required List<CustomerDto> users, required int total}) =
      _CustomerListDto;

  factory CustomerListDto.fromJson(Map<String, dynamic> json) => _$CustomerListDtoFromJson(json);
}

String _clean(String? value) => value?.trim() ?? '';
