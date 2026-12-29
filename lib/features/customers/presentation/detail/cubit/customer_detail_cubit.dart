import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/error/result.dart';
import '../../../domain/entities/customer_detail.dart';
import '../../../domain/repositories/customer_repository.dart';

part 'customer_detail_cubit.freezed.dart';
part 'customer_detail_state.dart';

/// Loads one customer. Each customer gets a cubit of their own, so in the
/// two-pane layout a slow reply can't replace the customer picked after it.
class CustomerDetailCubit extends Cubit<CustomerDetailState> {
  CustomerDetailCubit({required this._repository, required this._customerId})
    : super(const CustomerDetailState.loading());

  final CustomerRepository _repository;
  final int _customerId;

  Future<void> load() async {
    emit(const CustomerDetailState.loading());
    final result = await _repository.getDetail(_customerId);
    if (isClosed) return;
    emit(switch (result) {
      Success(:final data) => CustomerDetailState.loaded(data),
      Failed(:final failure) => CustomerDetailState.failed(failure),
    });
  }
}
