import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora/main.dart';

Future<void> operar(WidgetTester tester, String a, String b, String op) async {
  await tester.enterText(find.byType(TextField).at(0), a);
  await tester.enterText(find.byType(TextField).at(1), b);
  await tester.tap(find.widgetWithText(ElevatedButton, op));
  await tester.pump();
}

void main() {
  testWidgets('Paso 1: se ve la pantalla de la calculadora', (tester) async {
    await tester.pumpWidget(const MiApp());

    expect(find.text('Calculadora'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsNWidgets(4));
    expect(find.text('Resultado: ---'), findsOneWidget);
  });

  testWidgets('Paso 2: 5 + 3 = 8.0 y aviso con un campo vacío', (tester) async {
    await tester.pumpWidget(const MiApp());

    await operar(tester, '5', '3', '+');
    expect(find.text('Resultado: 8.0'), findsOneWidget);

    await operar(tester, '5', '', '+');
    expect(find.text('Resultado: Escribe dos números válidos'), findsOneWidget);
  });
}
