import 'package:flutter/material.dart';

import 'currency_dropdown.dart';

class CurrencySelectorRow extends StatelessWidget {
  final String from;
  final String to;
  final ValueChanged<String> onFromChanged;
  final ValueChanged<String> onToChanged;
  final VoidCallback onSwap;

  const CurrencySelectorRow({
    super.key,
    required this.from,
    required this.to,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onSwap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CurrencyDropdown(value: from, onChanged: onFromChanged),
        ),
        IconButton.filledTonal(
          tooltip: 'Поменять валюты местами',
          onPressed: onSwap,
          icon: const Icon(Icons.swap_horiz),
        ),
        Expanded(
          child: CurrencyDropdown(value: to, onChanged: onToChanged),
        ),
      ],
    );
  }
}
