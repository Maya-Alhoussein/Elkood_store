import 'package:dio/dio.dart';

/// The kinds of failure the app can show to the user.
enum ApiErrorType {
  timeout,
  noConnection,
  invalidCredentials,
  usernameTaken,
  server,
  unknown,
}

/// A network or auth failure, independent of the UI language.
class ApiException implements Exception {
  const ApiException(this.type, {this.statusCode});

  final ApiErrorType type;
  final int? statusCode;

  factory ApiException.fromDio(DioException e) {
    final status = e.response?.statusCode;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(ApiErrorType.timeout);
      case DioExceptionType.connectionError:
        return const ApiException(ApiErrorType.noConnection);
      case DioExceptionType.badResponse:
        if (status == 401) {
          return ApiException(
            ApiErrorType.invalidCredentials,
            statusCode: status,
          );
        }
        return ApiException(ApiErrorType.server, statusCode: status);
      default:
        return const ApiException(ApiErrorType.unknown);
    }
  }

  @override
  String toString() => 'ApiException(${type.name}, status: $statusCode)';
}
