import 'package:flutter/material.dart';

void main() {
  runApp(const ViagemApp());
}

class ViagemApp extends StatelessWidget {
  const ViagemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cálculo del Viaje',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const ViagemPage(),
    );
  }
}


class ViagemPage extends StatefulWidget {
  const ViagemPage({super.key});

  @override
  State<ViagemPage> createState() => _ViagemPageState();
}

class _ViagemPageState extends State<ViagemPage> {
  final TextEditingController distanciaController = TextEditingController();
  final TextEditingController precioCombustivelController = TextEditingController();
  final TextEditingController consumoController = TextEditingController();
  final TextEditingController velocidadController = TextEditingController();

  double? custoEstimado;
  double? tempoEstimado;

  void calcular() {
    final double? distancia = double.tryParse(distanciaController.text);
    final double? precio = double.tryParse(precioCombustivelController.text);
    final double? consumo = double.tryParse(consumoController.text);
    final double? velocidad = double.tryParse(velocidadController.text);

    if (distancia != null && precio != null && consumo != null && consumo > 0 && velocidad != null && velocidad > 0) {
      setState(() {
        custoEstimado = (distancia / consumo) * precio;
        tempoEstimado = distancia / velocidad;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, insira valores válidos!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo del Viaje'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: distanciaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Distancia (km)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: precioCombustivelController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio do combustible ()',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Consumo do veículo (km/L)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: velocidadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Velocidad média (km/h)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 25),
            if (custoEstimado != null && tempoEstimado != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💰 Custo estimado: R\$ ${custoEstimado!.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '⏱️ Tempo estimado: ${tempoEstimado!.toStringAsFixed(2)} horas',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}