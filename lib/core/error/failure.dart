import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Every way a request can fail, as the rest of the app sees it.
///
/// The data layer maps Dio and parsing errors to one of these, so no other
/// layer needs to know which HTTP client is used.
@freezed
sealed class Failure with _$Failure {
  const Failure._();

  const factory Failure.offline() = OfflineFailure;
  const factory Failure.timeout() = TimeoutFailure;
  const factory Failure.server({int? statusCode}) = ServerFailure;
  const factory Failure.notFound() = NotFoundFailure;
  const factory Failure.unexpected() = UnexpectedFailure;

  /// The server was never reached, so saved data is the best we can show.
  bool get isConnectionProblem => this is OfflineFailure || this is TimeoutFailure;
}
