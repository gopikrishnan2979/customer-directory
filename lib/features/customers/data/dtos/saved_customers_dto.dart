import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer_dto.dart';

part 'saved_customers_dto.freezed.dart';
part 'saved_customers_dto.g.dart';

@freezed
abstract class SavedCustomersDto with _$SavedCustomersDto {
  const factory SavedCustomersDto({
    required List<CustomerDto> customers,
    required int total,
    required DateTime savedAt,
  }) = _SavedCustomersDto;

  factory SavedCustomersDto.fromJson(Map<String, dynamic> json) =>
      _$SavedCustomersDtoFromJson(json);
}
