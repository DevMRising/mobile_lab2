import 'package:flutter_test/flutter_test.dart';

import 'package:converter/state/converter_state.dart';

void main() {
  group('ConverterState.validateAmount', () {
    late ConverterState state;

    setUp(() => state = ConverterState());

    test('rejects empty input', () {
      expect(state.validateAmount(''), isNotNull);
      expect(state.validateAmount('   '), isNotNull);
    });

    test('rejects non-numeric input', () {
      expect(state.validateAmount('abc'), isNotNull);
    });

    test('rejects negative and zero amounts', () {
      expect(state.validateAmount('-5'), isNotNull);
      expect(state.validateAmount('0'), isNotNull);
    });

    test('accepts positive numbers, comma or dot separated', () {
      expect(state.validateAmount('100'), isNull);
      expect(state.validateAmount('12,5'), isNull);
      expect(state.validateAmount('0.01'), isNull);
    });
  });

  test('swapCurrencies exchanges from and to', () {
    final state = ConverterState()
      ..setFrom('USD')
      ..setTo('EUR');
    state.swapCurrencies();
    expect(state.fromCurrency, 'EUR');
    expect(state.toCurrency, 'USD');
  });
}
