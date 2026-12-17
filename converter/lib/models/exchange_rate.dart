class ExchangeRate {
  final String from;
  final String to;
  final double rate;
  final double amount;
  final double result;
  final DateTime fetchedAt;

  const ExchangeRate({
    required this.from,
    required this.to,
    required this.rate,
    required this.amount,
    required this.result,
    required this.fetchedAt,
  });

  factory ExchangeRate.fromLatestJson(
    Map<String, dynamic> json, {
    required String to,
    required double amount,
  }) {
    final rates = json['rates'];
    if (rates is! Map) {
      throw const FormatException('missing rates');
    }

    final base = json['base_code'] as String? ?? '';
    final rate = _toDouble(rates[to]);
    if (rate <= 0) {
      throw FormatException('no rate for $to');
    }

    return ExchangeRate(
      from: base,
      to: to,
      rate: rate,
      amount: amount,
      result: amount * rate,
      fetchedAt: _parseTime(json['time_last_update_unix']),
    );
  }

  static double _toDouble(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse('$value') ?? 0;
  }

  static DateTime _parseTime(Object? value) {
    if (value is num) {
      return DateTime.fromMillisecondsSinceEpoch(
        value.toInt() * 1000,
        isUtc: true,
      ).toLocal();
    }
    return DateTime.now();
  }
}
