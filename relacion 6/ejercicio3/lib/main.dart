import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    title: 'Ejercicio 3: Rutas Nombradas',
    initialRoute: '/', // Ruta de inicio
    routes: {
      '/': (context) => const InicioPage(),
      '/segunda': (context) => const SegundaPage(),
    },
  ));
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio con Rutas')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ir a la segunda pantalla'),
          onPressed: () {
            // Navegamos por nombre
            Navigator.pushNamed(context, '/segunda');
          },
        ),
      ),
    );
  }
}

class SegundaPage extends StatelessWidget {
  const SegundaPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Segunda Pantalla')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Volver'),
        ),
      ),
    );
  }
}