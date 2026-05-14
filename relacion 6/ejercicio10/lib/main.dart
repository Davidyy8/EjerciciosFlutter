import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Creamos un "provider", que almacenará un valor (en este caso "¡Hola Riverpod!").
// A diferencia de Provider, aquí los providers son globales.
final helloWorldProvider = Provider((ref) => '¡Hola Riverpod!');

void main() {
  runApp(
    // 2. Para que Riverpod funcione, debemos envolver toda la app en un ProviderScope.
    // Aquí es donde se guardará el estado de todos nuestros providers.
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

// 3. En lugar de StatelessWidget, usamos ConsumerWidget para poder "escuchar" providers.
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // 4. Notarás que el método build ahora recibe un parámetro extra: 'WidgetRef ref'
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    // 5. Usamos ref.watch para obtener el valor del provider. 
    // Si el valor cambiara, este widget se redibujaría solo.
    final String value = ref.watch(helloWorldProvider);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejemplo Riverpod')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Dato obtenido del provider:'),
              Text(
                value,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}