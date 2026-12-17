class Currency {
  final String code;
  final String name;
  final String symbol;

  const Currency(this.code, this.name, this.symbol);

  @override
  String toString() => code;
}

const List<Currency> supportedCurrencies = [
  Currency('USD', 'Доллар США', r'$'),
  Currency('EUR', 'Евро', '€'),
  Currency('RUB', 'Российский рубль', '₽'),
  Currency('GBP', 'Фунт стерлингов', '£'),
  Currency('CNY', 'Китайский юань', '¥'),
  Currency('JPY', 'Японская йена', '¥'),
  Currency('KZT', 'Казахстанский тенге', '₸'),
  Currency('BYN', 'Белорусский рубль', 'Br'),
  Currency('INR', 'Индийский рупий', 'R'),
];

Currency currencyByCode(String code) {
  return supportedCurrencies.firstWhere(
    (c) => c.code == code,
    orElse: () => supportedCurrencies.first,
  );
}
