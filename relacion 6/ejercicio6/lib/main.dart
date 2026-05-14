import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => const GestureExample(),
        '/swipe': (context) => const SwipeGestureExample(),
      },
    );
  }
}

// --- PANTALLA 1: GESTURE DETECTOR + SHADERMASK ---
class GestureExample extends StatelessWidget {
  const GestureExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GestureDetector & ShaderMask')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // EFECTO SHADERMASK: Texto con degradado
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Colors.blue, Colors.purple, Colors.red],
              ).createShader(bounds),
              child: const Text(
                "TEXTO CON DEGRADADO",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // El color base debe ser blanco para que el degradado se vea bien
                ),
              ),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () => print("Container azul pulsado"),
              child: Container(
                width: 150,
                height: 150,
                color: Colors.blue,
                child: const Center(child: Text("GestureDetector", style: TextStyle(color: Colors.white))),
              ),
            ),
            const SizedBox(height: 40),
            // BOTÓN INKWELL DE NAVEGACIÓN
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  debugPrint("InkWell tocado - Navegando...");
                  Navigator.pushNamed(context, '/swipe');
                },
                child: const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Cambia de página",
                    style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA 2: SWIPE Y VOLVER ---
class SwipeGestureExample extends StatefulWidget {
  const SwipeGestureExample({super.key});

  @override
  _SwipeGestureExampleState createState() => _SwipeGestureExampleState();
}

class _SwipeGestureExampleState extends State<SwipeGestureExample> {
  Color _backgroundColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swipe & Return')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx > 0) setState(() => _backgroundColor = Colors.green);
                else if (details.delta.dx < 0) setState(() => _backgroundColor = Colors.red);
              },
              child: Container(
                width: 200,
                height: 200,
                color: _backgroundColor,
                child: const Center(child: Text('Swipe horizontal', style: TextStyle(color: Colors.white))),
              ),
            ),
            const SizedBox(height: 40),
            // BOTÓN INKWELL PARA VOLVER
            Material(
              color: Colors.grey[200],
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("Cambia de página (Volver)"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}