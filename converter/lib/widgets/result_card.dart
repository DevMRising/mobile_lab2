import 'package:flutter/material.dart';

import '../models/currency.dart';
import '../models/exchange_rate.dart';

class ResultCard extends StatelessWidget {
  final ExchangeRate rate;

  const ResultCard({super.key, required this.rate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fromSymbol = currencyByCode(rate.from).symbol;
    final toSymbol = currencyByCode(rate.to).symbol;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Результат',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '${rate.amount.toStringAsFixed(2)} $fromSymbol '
              '= ${rate.result.toStringAsFixed(2)} $toSymbol',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '1 ${rate.from} = ${rate.rate.toStringAsFixed(4)} ${rate.to}',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Обновлено: ${_formatTime(rate.fetchedAt)}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(time.day)}.${two(time.month)}.${time.year} '
        '${two(time.hour)}:${two(time.minute)}';
  }
}
