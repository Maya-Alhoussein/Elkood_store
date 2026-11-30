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

  /// Builds the error for a non-2xx HTTP response.
  factory ApiException.fromStatus(int status) {
    // fakestoreapi.com answers a wrong username/password with 401.
    if (status == 401) {
      return ApiException(ApiErrorType.invalidCredentials, statusCode: status);
    }
    return ApiException(ApiErrorType.server, statusCode: status);
  }

  @override
  String toString() => 'ApiException(${type.name}, status: $statusCode)';
}
