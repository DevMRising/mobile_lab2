import 'package:flutter/foundation.dart';

import '../data/api_client.dart';
import '../data/currency_repository.dart';
import '../models/exchange_rate.dart';

enum ConverterStatus { idle, loading, success, error }

class ConverterState extends ChangeNotifier {
  final CurrencyRepository _repository;

  ConverterState({CurrencyRepository? repository})
      : _repository = repository ?? CurrencyRepository();

  String fromCurrency = 'USD';
  String toCurrency = 'EUR';
  ConverterStatus status = ConverterStatus.idle;

  ExchangeRate? rate;
  String? errorMessage;

  bool get isLoading => status == ConverterStatus.loading;
  bool get hasError => status == ConverterStatus.error;
  bool get hasResult => status == ConverterStatus.success && rate != null;

  void swapCurrencies() {
    final tmp = fromCurrency;
    fromCurrency = toCurrency;
    toCurrency = tmp;
    notifyListeners();
  }

  void setFrom(String code) {
    fromCurrency = code;
    notifyListeners();
  }

  void setTo(String code) {
    toCurrency = code;
    notifyListeners();
  }

  String? validateAmount(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return 'Введите сумму';
    final value = double.tryParse(text.replaceAll(',', '.'));
    if (value == null) return 'Некорректное число';
    if (value < 0) return 'Сумма не может быть отрицательной';
    if (value == 0) return 'Сумма должна быть больше нуля';
    return null;
  }

  Future<void> convert(String rawAmount) async {
    final validationError = validateAmount(rawAmount);
    if (validationError != null) {
      status = ConverterStatus.error;
      errorMessage = validationError;
      rate = null;
      notifyListeners();
      return;
    }

    final amount = double.parse(rawAmount.trim().replaceAll(',', '.'));

    status = ConverterStatus.loading;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.convert(
        from: fromCurrency,
        to: toCurrency,
        amount: amount,
      );
      rate = result;
      status = ConverterStatus.success;
    } on ApiException catch (e) {
      errorMessage = e.message;
      status = ConverterStatus.error;
    } catch (_) {
      errorMessage = 'Непредвиденная ошибка. Попробуйте ещё раз.';
      status = ConverterStatus.error;
    }
    notifyListeners();
  }
}
