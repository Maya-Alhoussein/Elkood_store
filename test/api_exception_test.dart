import 'package:dio/dio.dart';
import 'package:elkood_store/core/localization/l10n_extension.dart';
import 'package:elkood_store/core/network/api_exception.dart';
import 'package:elkood_store/l10n/app_localizations_ar.dart';
import 'package:elkood_store/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _dio(DioExceptionType type, {int? status}) {
  final options = RequestOptions(path: '/');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response(requestOptions: options, statusCode: status),
  );
}

void main() {
  test('maps Dio failures to error types', () {
    expect(
      ApiException.fromDio(_dio(DioExceptionType.connectionTimeout)).type,
      ApiErrorType.timeout,
    );
    expect(
      ApiException.fromDio(_dio(DioExceptionType.connectionError)).type,
      ApiErrorType.noConnection,
    );
    expect(
      ApiException.fromDio(_dio(DioExceptionType.badResponse, status: 401))
          .type,
      ApiErrorType.invalidCredentials,
    );
    final server =
        ApiException.fromDio(_dio(DioExceptionType.badResponse, status: 500));
    expect(server.type, ApiErrorType.server);
    expect(server.statusCode, 500);
  });

  test('messages are translated to the current language', () {
    const e = ApiException(ApiErrorType.invalidCredentials);
    expect(
      e.localizedMessage(AppLocalizationsEn()),
      'Username or password is incorrect.',
    );
    expect(
      e.localizedMessage(AppLocalizationsAr()),
      'اسم المستخدم أو كلمة المرور غير صحيحة.',
    );
    expect(
      const ApiException(ApiErrorType.server, statusCode: 503)
          .localizedMessage(AppLocalizationsEn()),
      contains('503'),
    );
  });
}
