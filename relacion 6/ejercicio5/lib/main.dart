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
      // Definición de rutas con nombres
      initialRoute: '/',
      routes: {
        '/': (context) => const GestureExample(),
        '/swipe': (context) => const SwipeGestureExample(),
      },
    );
  }
}

// --- PANTALLA 1: GESTURE DETECTOR (TAP) ---
class GestureExample extends StatelessWidget {
  const GestureExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GestureDetector (Tap)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                // Verás este mensaje en la consola de VS Code/Terminal
                print("Container tapped!");
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('¡Container pulsado!')),
                );
              },
              child: Container(
                width: 200,
                height: 200,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    "Tap Me!",
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/swipe'),
              child: const Text('Ir a ejemplo de Swipe'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA 2: SWIPE Y EFECTO INKWELL ---
class SwipeGestureExample extends StatefulWidget {
  const SwipeGestureExample({super.key});

  @override
  _SwipeGestureExampleState createState() => _SwipeGestureExampleState();
}

class _SwipeGestureExampleState extends State<SwipeGestureExample> {
  Color _backgroundColor = Colors.blue;

  void _changeColorOnSwipe(DragUpdateDetails details) {
    if (details.delta.dx > 0) {
      setState(() => _backgroundColor = Colors.green); // Derecha
    } else if (details.delta.dx < 0) {
      setState(() => _backgroundColor = Colors.red);   // Izquierda
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swipe & InkWell')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Usamos GestureDetector para el Swipe (Deslizar)
            GestureDetector(
              onHorizontalDragUpdate: _changeColorOnSwipe,
              child: Container(
                width: 200,
                height: 100,
                color: _backgroundColor,
                child: const Center(
                  child: Text('Swipe horizontal', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Usamos InkWell para el efecto de ondulación (Ripple)
            Material( // InkWell necesita un widget Material cerca para pintar la onda
              color: Colors.orange,
              child: InkWell(
                onTap: () {}, // Efecto visual al tocar
                splashColor: Colors.yellow, // Color de la onda
                child: const SizedBox(
                  width: 200,
                  height: 100,
                  child: Center(
                    child: Text('Tócame (Efecto InkWell)', 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver al Tap'),
            ),
          ],
        ),
      ),
    );
  }
}