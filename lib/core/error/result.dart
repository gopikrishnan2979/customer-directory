import 'package:freezed_annotation/freezed_annotation.dart';

import 'failure.dart';

part 'result.freezed.dart';

/// The outcome of a call that can fail. Being sealed, a `switch` on it does not
/// compile until both cases are handled.
@freezed
sealed class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(Failure failure) = Failed<T>;
}
