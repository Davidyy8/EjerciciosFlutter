import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // Envolvemos la App en un ChangeNotifierProvider para que el estado
    // esté disponible en todo el árbol de widgets.
    ChangeNotifierProvider(
      create: (context) => CounterModel(),
      child: const MyApp(),
    ),
  );
}

// --- LÓGICA DE NEGOCIO (MODELO) ---
class CounterModel extends ChangeNotifier {
  int _counter = 1;

  int get counter => _counter;

  void multiplyCounter() {
    _counter *= 2;
    // Notifica a todos los widgets que están "escuchando" para que se redibujen
    notifyListeners();
  }

  void resetCounter() {
    _counter = 1;
    notifyListeners();
  }
}

// --- INTERFAZ DE USUARIO ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider: Multiplicador')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Valor gestionado por Provider:', style: TextStyle(fontSize: 16)),
            
            // Consumer solo redibuja lo que está dentro cuando cambia el estado
            Consumer<CounterModel>(
              builder: (context, model, child) => Text(
                '${model.counter}',
                style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Botón Multiplicar
            ElevatedButton(
              onPressed: () {
                // Accedemos al modelo y llamamos a la función
                Provider.of<CounterModel>(context, listen: false).multiplyCounter();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              child: const Text('Multiplicar x2'),
            ),
            
            const SizedBox(height: 10),
            
            // Botón Reset
            ElevatedButton(
              onPressed: () {
                Provider.of<CounterModel>(context, listen: false).resetCounter();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
              child: const Text('Resetear'),
            ),
          ],
        ),
      ),
    );
  }
}