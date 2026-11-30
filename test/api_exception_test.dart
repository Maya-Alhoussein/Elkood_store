import 'dart:async';
import 'dart:convert';

import 'package:elkood_store/core/localization/l10n_extension.dart';
import 'package:elkood_store/core/network/api_client.dart';
import 'package:elkood_store/core/network/api_exception.dart';
import 'package:elkood_store/l10n/app_localizations_ar.dart';
import 'package:elkood_store/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

ApiClient _clientReturning(Future<http.Response> Function() respond) =>
    ApiClient(client: MockClient((_) => respond()));

Matcher _throwsType(ApiErrorType type) =>
    throwsA(isA<ApiException>().having((e) => e.type, 'type', type));

void main() {
  group('ApiClient', () {
    test('decodes JSON on success', () async {
      final api = _clientReturning(
        () async => http.Response(jsonEncode({'id': 1}), 200),
      );
      expect(await api.get('/products/1'), {'id': 1});
    });

    test('401 becomes invalidCredentials', () {
      final api = _clientReturning(
        () async => http.Response('username or password is incorrect', 401),
      );
      expect(
        api.post('/auth/login'),
        _throwsType(ApiErrorType.invalidCredentials),
      );
    });

    test('500 becomes a server error with its status code', () {
      final api = _clientReturning(() async => http.Response('', 500));
      expect(
        api.get('/products'),
        throwsA(
          isA<ApiException>()
              .having((e) => e.type, 'type', ApiErrorType.server)
              .having((e) => e.statusCode, 'statusCode', 500),
        ),
      );
    });

    test('network failure becomes noConnection', () {
      final api = _clientReturning(
        () async => throw http.ClientException('Failed host lookup'),
      );
      expect(api.get('/products'), _throwsType(ApiErrorType.noConnection));
    });

    test('timeout becomes timeout', () {
      final api = _clientReturning(() async => throw TimeoutException(null));
      expect(api.get('/products'), _throwsType(ApiErrorType.timeout));
    });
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
      const ApiException(
        ApiErrorType.server,
        statusCode: 503,
      ).localizedMessage(AppLocalizationsEn()),
      contains('503'),
    );
  });
}
