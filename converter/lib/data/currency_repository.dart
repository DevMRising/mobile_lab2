import '../models/exchange_rate.dart';
import 'api_client.dart';

class CurrencyRepository {
  final ApiClient _api;

  CurrencyRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<ExchangeRate> convert({
    required String from,
    required String to,
    required double amount,
  }) async {
    final json = await _api.getJson({'from': from});

    if (json['result'] != 'success') {
      final reason = json['error-type'] as String?;
      throw ApiException(reason ?? 'Не удалось получить курс валют.');
    }

    try {
      return ExchangeRate.fromLatestJson(json, to: to, amount: amount);
    } on FormatException {
      throw const ApiException('Не удалось разобрать ответ сервера.');
    }
  }
}
