import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora/main.dart';

void main() {
  testWidgets('Paso 1: se ve la pantalla de la calculadora', (tester) async {
    await tester.pumpWidget(const MiApp());

    expect(find.text('Calculadora'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsNWidgets(4));
    expect(find.text('Resultado: ---'), findsOneWidget);
  });
}
