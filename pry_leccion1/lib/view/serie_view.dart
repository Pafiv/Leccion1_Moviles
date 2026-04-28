import 'package:flutter/material.dart';
import '../controller/serie_controller.dart';

class SeriePage extends StatefulWidget {
  const SeriePage({super.key});

  @override
  State<SeriePage> createState() => _SeriePageState();
}

class _SeriePageState extends State<SeriePage> {
  final nController = TextEditingController();
  final SerieController controller = SerieController();

  String resultado = '';

  void calcular() {
    final n = int.tryParse(nController.text);

    if (n == null || n <= 0) {
      setState(() {
        resultado = 'Error: ingrese un número entero mayor a 0.';
      });
      return;
    }

    final modelo = controller.calcularSerie(n);

    setState(() {
      resultado =
      'Serie: ${modelo.serie}\n'
      'Suma de los ${modelo.n} elementos: ${modelo.suma}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suma de Serie Numérica'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Serie: 1, 5, 3, 7, 5, 9, 7, ...',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: nController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Ingrese n elementos',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular suma'),
            ),

            const SizedBox(height: 20),

            Text(
              resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}