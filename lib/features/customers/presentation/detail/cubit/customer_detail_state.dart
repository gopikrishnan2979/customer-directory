part of 'customer_detail_cubit.dart';

@freezed
sealed class CustomerDetailState with _$CustomerDetailState {
  const factory CustomerDetailState.loading() = CustomerDetailLoading;
  const factory CustomerDetailState.loaded(CustomerDetail detail) = CustomerDetailLoaded;
  const factory CustomerDetailState.failed(Failure failure) = CustomerDetailFailed;
}
