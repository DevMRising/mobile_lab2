import 'package:flutter/material.dart';

import '../state/converter_state.dart';
import '../widgets/amount_field.dart';
import '../widgets/currency_selector_row.dart';
import '../widgets/result_card.dart';
import '../widgets/status_area.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final _state = ConverterState();
  final _amountController = TextEditingController();
  String? _inputError;

  @override
  void dispose() {
    _amountController.dispose();
    _state.dispose();
    super.dispose();
  }

  Future<void> _convert() async {
    setState(() {
      _inputError = _state.validateAmount(_amountController.text);
    });
    if (_inputError != null) return;
    await _state.convert(_amountController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Конвертер валют')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AnimatedBuilder(
            animation: _state,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AmountField(
                    controller: _amountController,
                    errorText: _inputError,
                    onSubmitted: (_) => _convert(),
                  ),
                  const SizedBox(height: 16),
                  CurrencySelectorRow(
                    from: _state.fromCurrency,
                    to: _state.toCurrency,
                    onFromChanged: _state.setFrom,
                    onToChanged: _state.setTo,
                    onSwap: _state.swapCurrencies,
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _state.isLoading ? null : _convert,
                    icon: const Icon(Icons.sync_alt),
                    label: const Text('Конвертировать'),
                  ),
                  const SizedBox(height: 24),
                  StatusArea(
                    isLoading: _state.isLoading,
                    errorMessage: _state.hasError ? _state.errorMessage : null,
                    result: _state.hasResult
                        ? ResultCard(rate: _state.rate!)
                        : null,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
