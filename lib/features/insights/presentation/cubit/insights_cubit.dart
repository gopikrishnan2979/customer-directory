import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/customer_insights.dart';
import '../../domain/get_customer_insights.dart';

part 'insights_cubit.freezed.dart';
part 'insights_state.dart';

/// Loads insights separately from the list, so neither waits for the other.
class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit(this._getInsights) : super(const InsightsState.loading());

  final GetCustomerInsights _getInsights;

  Future<void> load() async {
    emit(const InsightsState.loading());
    await _fetch(refresh: false);
  }

  /// Keeps the current charts on screen, also if the refresh fails.
  Future<void> refresh() => _fetch(refresh: true);

  Future<void> _fetch({required bool refresh}) async {
    final result = await _getInsights(refresh: refresh);
    if (isClosed) return;
    switch (result) {
      case Success(:final data):
        emit(InsightsState.loaded(data));
      case Failed(:final failure):
        if (state is! InsightsLoaded) emit(InsightsState.failed(failure));
    }
  }
}
