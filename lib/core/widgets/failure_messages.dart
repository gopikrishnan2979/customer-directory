import '../error/failure.dart';
import 'state_illustration.dart';

/// What a [Failure] is called on screen.
extension FailureMessages on Failure {
  StateIllustrationKind get illustration =>
      isConnectionProblem ? StateIllustrationKind.offline : StateIllustrationKind.serverError;

  String get listTitle => switch (this) {
    OfflineFailure() => 'You’re offline',
    TimeoutFailure() => 'That took too long',
    _ => 'Customers didn’t load',
  };

  String get listMessage => switch (this) {
    OfflineFailure() => 'Connect to the internet, then retry to load customers.',
    TimeoutFailure() => 'The connection is slow or the server is busy. Try again in a moment.',
    _ => 'The server had a problem. Your connection is fine, so try again in a moment.',
  };

  String get detailMessage => switch (this) {
    OfflineFailure() => 'You’re offline. Reconnect, then retry.',
    TimeoutFailure() => 'The connection is slow. Try again in a moment.',
    NotFoundFailure() => 'This customer no longer exists.',
    _ => 'The server had a problem. Try again in a moment.',
  };

  /// Trying again can't bring back something that isn't there.
  bool get canRetry => this is! NotFoundFailure;
}
