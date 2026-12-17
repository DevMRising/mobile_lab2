import 'package:flutter_test/flutter_test.dart';

import 'package:converter/main.dart';

void main() {
  testWidgets('Converter screen renders core controls', (tester) async {
    await tester.pumpWidget(const ConverterApp());

    expect(find.text('Конвертер валют'), findsOneWidget);
    expect(find.text('Сумма'), findsOneWidget);
    expect(find.text('Конвертировать'), findsOneWidget);
  });
}
