import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: PantallaEmisora()));

class PantallaEmisora extends StatelessWidget {
  const PantallaEmisora({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 4: Enviar Datos')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Enviar "Hola desde el Origen"'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PantallaReceptora(
                  mensaje: '¡Hola! Estos son los datos enviados.',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class PantallaReceptora extends StatelessWidget {
  final String mensaje; // Variable para recibir el dato

  const PantallaReceptora({super.key, required this.mensaje});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla Receptora')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Mensaje recibido:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(mensaje, style: const TextStyle(fontSize: 20, color: Colors.blue)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      ),
    );
  }
}