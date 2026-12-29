part of 'insights_cubit.dart';

@freezed
sealed class InsightsState with _$InsightsState {
  const factory InsightsState.loading() = InsightsLoading;
  const factory InsightsState.loaded(CustomerInsights insights) = InsightsLoaded;
  const factory InsightsState.failed(Failure failure) = InsightsFailed;
}
