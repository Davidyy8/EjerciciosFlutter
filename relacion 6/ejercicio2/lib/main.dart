import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: PantallaInicio()));

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 2: Push Directo')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ir a Pantalla Destino'),
          onPressed: () {
            // Navegación directa
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PantallaDestino()),
            );
          },
        ),
      ),
    );
  }
}

class PantallaDestino extends StatelessWidget {
  const PantallaDestino({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla Destino')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context), // Volver atrás
          child: const Text('Regresar'),
        ),
      ),
    );
  }
}