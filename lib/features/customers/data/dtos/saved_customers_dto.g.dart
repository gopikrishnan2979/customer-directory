// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_customers_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedCustomersDto _$SavedCustomersDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SavedCustomersDto', json, ($checkedConvert) {
      final val = _SavedCustomersDto(
        customers: $checkedConvert(
          'customers',
          (v) => (v as List<dynamic>)
              .map((e) => CustomerDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num).toInt()),
        savedAt: $checkedConvert('savedAt', (v) => DateTime.parse(v as String)),
      );
      return val;
    });

Map<String, dynamic> _$SavedCustomersDtoToJson(_SavedCustomersDto instance) => <String, dynamic>{
  'customers': instance.customers.map((e) => e.toJson()).toList(),
  'total': instance.total,
  'savedAt': instance.savedAt.toIso8601String(),
};
