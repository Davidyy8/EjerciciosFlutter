import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 1: Navegación y Cards',
      debugShowCheckedModeBanner: false,
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/detalle': (context) => const DetailPage(),
      },
    );
  }
}

// --- PANTALLA PRINCIPAL (HOME) ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Destinos')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // CARD 1
          _buildCard(
            context,
            title: 'Montaña Nevada',
            image: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=500',
            description: 'Explora los picos más altos y el aire puro.',
            routeArgs: {'nombre': 'Montaña Nevada', 'desc': 'Esta es la vista detallada de los Alpes suizos.'},
          ),
          const SizedBox(height: 16),
          // CARD 2
          _buildCard(
            context,
            title: 'Playa Paraíso',
            image: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=500',
            description: 'Relájate bajo el sol y el agua cristalina.',
            routeArgs: {'nombre': 'Playa Paraíso', 'desc': 'Un rincón secreto en el Caribe para descansar.'},
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para crear las Cards
  Widget _buildCard(BuildContext context, {
    required String title, 
    required String image, 
    required String description, 
    required Map<String, String> routeArgs
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Column(
        children: [
          Image.network(image, height: 150, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(description),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // Navegación usando RUTA NOMBRADA y pasando ARGUMENTOS
                      Navigator.pushNamed(context, '/detalle', arguments: routeArgs);
                    },
                    child: const Text('LEER MÁS'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- PANTALLA DE DETALLE (DINÁMICA) ---
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Recuperamos los argumentos pasados por la ruta
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    return Scaffold(
      appBar: AppBar(title: Text(args['nombre']!)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(Icons.info_outline, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            Text(
              args['nombre']!,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              args['desc']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Volver a la Home'),
            ),
          ],
        ),
      ),
    );
  }
}