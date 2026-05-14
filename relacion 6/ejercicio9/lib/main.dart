import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MyDataModel(),
      child: const MyApp(),
    ),
  );
}

// 1. EL MODELO (Lógica de negocio)
// Hereda de ChangeNotifier para tener capacidad de notificación
class MyDataModel extends ChangeNotifier {
  String _message = "Estado Inicial";

  String get message => _message;

  void updateMessage(String newMessage) {
    _message = newMessage;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const ProviderHomeScreen(),
    );
  }
}

// 2. LA INTERFAZ (UI)
class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos el modelo (sin escuchar cambios aquí directamente)
    final myData = Provider.of<MyDataModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Tinguar - Guía Provider')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Dato almacenado en el Provider:",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            // El Consumer escucha y se redibuja automáticamente
            Consumer<MyDataModel>(
              builder: (context, model, child) => Text(
                model.message,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => myData.updateMessage("¡Estado Actualizado! 🚀"),
              child: const Text("Actualizar Mensaje"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => myData.updateMessage("Estado Inicial"),
              child: const Text("Resetear"),
            ),
          ],
        ),
      ),
    );
  }
}