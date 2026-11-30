import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'api_endpoints.dart';
import 'api_exception.dart';

/// Single HTTP client for the app. Converts every failure (no connection,
/// timeout, non-2xx status) into an [ApiException] so the UI only deals with
/// one error type.
class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  static const _timeout = Duration(seconds: 20);
  static const _headers = {'Content-Type': 'application/json'};

  final http.Client _client;

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) => _send(
    'GET',
    path,
    () => _client.get(_uri(path, query), headers: _headers),
  );

  Future<dynamic> post(String path, {Object? data}) => _send(
    'POST',
    path,
    () => _client.post(
      _uri(path),
      headers: _headers,
      body: data == null ? null : jsonEncode(data),
    ),
  );

  Uri _uri(String path, [Map<String, dynamic>? query]) =>
      Uri.parse('${ApiEndpoints.baseUrl}$path')
          .replace(queryParameters: query?.map((k, v) => MapEntry(k, '$v')));

  Future<dynamic> _send(
    String method,
    String path,
    Future<http.Response> Function() request,
  ) async {
    final http.Response response;
    try {
      response = await request().timeout(_timeout);
    } on TimeoutException {
      throw const ApiException(ApiErrorType.timeout);
    } on http.ClientException {
      // Thrown for DNS / socket failures, i.e. no internet.
      throw const ApiException(ApiErrorType.noConnection);
    }

    if (kDebugMode) debugPrint('[$method] $path -> ${response.statusCode}');

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException.fromStatus(response.statusCode);
    }
    if (response.body.isEmpty) return null;

    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      throw ApiException(ApiErrorType.unknown, statusCode: response.statusCode);
    }
  }
}
