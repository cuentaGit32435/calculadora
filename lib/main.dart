import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

// La app: un MaterialApp que muestra la pantalla de la calculadora.
class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const PantallaCalculadora(),
    );
  }
}

// PASO 1: pantalla ESTÁTICA (StatelessWidget).
// Dibuja siempre lo mismo: ningún dato cambia.
class PantallaCalculadora extends StatelessWidget {
  const PantallaCalculadora({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold: la estructura de una pantalla (barra superior + cuerpo)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Primer número',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Segundo número',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Row pone los cuatro botones en horizontal.
            // Expanded reparte el ancho en partes iguales.
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('+'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('-'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('×'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('÷'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Cuadro del resultado: por ahora siempre dice lo mismo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Resultado: ---',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
