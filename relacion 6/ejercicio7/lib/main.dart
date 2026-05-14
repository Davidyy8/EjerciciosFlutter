import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterExercise(),
    );
  }
}

class CounterExercise extends StatefulWidget {
  const CounterExercise({super.key});

  @override
  State<CounterExercise> createState() => _CounterExerciseState();
}

class _CounterExerciseState extends State<CounterExercise> {
  // Variable de estado
  int _counter = 1;

  // Función para multiplicar por dos
  void _multiplyCounter() {
    setState(() {
      _counter *= 2;
    });
  }

  // Función para resetear
  void _resetCounter() {
    setState(() {
      _counter = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio Contador Avanzado')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Valor actual:', style: TextStyle(fontSize: 18)),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 30),
            // Botón Multiplicar
            ElevatedButton(
              onPressed: _multiplyCounter,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              child: const Text('Multiplicar x2'),
            ),
            const SizedBox(height: 10),
            // Botón Reset
            ElevatedButton(
              onPressed: _resetCounter,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
              child: const Text('Resetear Contador'),
            ),
          ],
        ),
      ),
    );
  }
}