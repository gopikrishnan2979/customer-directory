// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerDto _$CustomerDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CustomerDto', json, ($checkedConvert) {
      final val = _CustomerDto(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        image: $checkedConvert('image', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        address: $checkedConvert(
          'address',
          (v) => v == null ? null : AddressDto.fromJson(v as Map<String, dynamic>),
        ),
        company: $checkedConvert(
          'company',
          (v) => v == null ? null : CompanyDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CustomerDtoToJson(_CustomerDto instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'email': instance.email,
  'image': instance.image,
  'phone': instance.phone,
  'address': instance.address?.toJson(),
  'company': instance.company?.toJson(),
};

_AddressDto _$AddressDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AddressDto', json, ($checkedConvert) {
      final val = _AddressDto(
        address: $checkedConvert('address', (v) => v as String?),
        city: $checkedConvert('city', (v) => v as String?),
        state: $checkedConvert('state', (v) => v as String?),
        postalCode: $checkedConvert('postalCode', (v) => v as String?),
        country: $checkedConvert('country', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AddressDtoToJson(_AddressDto instance) => <String, dynamic>{
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'postalCode': instance.postalCode,
  'country': instance.country,
};

_CompanyDto _$CompanyDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CompanyDto', json, ($checkedConvert) {
      final val = _CompanyDto(
        name: $checkedConvert('name', (v) => v as String?),
        department: $checkedConvert('department', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CompanyDtoToJson(_CompanyDto instance) => <String, dynamic>{
  'name': instance.name,
  'department': instance.department,
  'title': instance.title,
};

_CustomerListDto _$CustomerListDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CustomerListDto', json, ($checkedConvert) {
      final val = _CustomerListDto(
        users: $checkedConvert(
          'users',
          (v) => (v as List<dynamic>)
              .map((e) => CustomerDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$CustomerListDtoToJson(_CustomerListDto instance) => <String, dynamic>{
  'users': instance.users.map((e) => e.toJson()).toList(),
  'total': instance.total,
};
