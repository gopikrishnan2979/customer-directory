import 'package:dio/dio.dart';

import '../error/failure.dart';

Failure mapExceptionToFailure(Exception exception) {
  if (exception is! DioException) return const Failure.unexpected();

  return switch (exception.type) {
    DioExceptionType.connectionError => const Failure.offline(),
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const Failure.timeout(),
    DioExceptionType.badResponse => switch (exception.response?.statusCode) {
      404 => const Failure.notFound(),
      final statusCode => Failure.server(statusCode: statusCode),
    },
    _ => const Failure.unexpected(),
  };
}
