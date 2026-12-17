import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

class ApiClient {
  final http.Client _client;
  final Uri baseUri;

  ApiClient({http.Client? client, Uri? baseUri})
      : _client = client ?? http.Client(),
        baseUri = baseUri ?? defaultBaseUri;

  static final Uri defaultBaseUri = Uri.parse(
    'https://open.er-api.com/v6/latest',
  );

  Future<Map<String, dynamic>> getJson(Map<String, String> query) async {
    final uri = baseUri.replace(
      path: '${baseUri.path}/${query['from']}',
    );
    late http.Response response;
    try {
      response =
          await _client.get(uri).timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw const ApiException(
        'Превышено время ожидания. Проверьте подключение к интернету.',
      );
    } catch (_) {
      throw const ApiException(
        'Не удалось соединиться с сервером. Проверьте подключение к интернету.',
      );
    }

    if (response.statusCode != 200) {
      throw ApiException('Сервер вернул ошибку ${response.statusCode}.');
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw const ApiException('Сервер вернул некорректный ответ.');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ApiException('Некорректный формат ответа сервера.');
    }
    return decoded;
  }
}
