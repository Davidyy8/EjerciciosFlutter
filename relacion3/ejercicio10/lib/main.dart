import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grid Navigation App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => GridHomePage(),
        '/ejercicio4': (context) => Ejercicio4Page(),
        '/ejercicio5': (context) => Ejercicio5Page(),
        '/ejercicio6': (context) => Ejercicio6Page(),
      },
    );
  }
}

class GridHomePage extends StatelessWidget {
  final List<Map<String, dynamic>> items = [
    {'title': 'Ejercicio 4', 'route': '/ejercicio4', 'icon': Icons.looks_one},
    {'title': 'Ejercicio 5', 'route': '/ejercicio5', 'icon': Icons.looks_two},
    {'title': 'Ejercicio 6', 'route': '/ejercicio6', 'icon': Icons.looks_3},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicios - Grid Navigation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,    // 2 columnas
            childAspectRatio: 1,  // cuadrícula equilibrada
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            var item = items[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, item['route']);
              },
              child: Card(
                color: Colors.blueAccent,
                elevation: 4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], size: 48, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      item['title'],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Ejercicio4Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ejercicio 4')),
      body: Center(child: Text('Contenido del Ejercicio 4')),
    );
  }
}

class Ejercicio5Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ejercicio 5')),
      body: Center(child: Text('Contenido del Ejercicio 5')),
    );
  }
}

class Ejercicio6Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ejercicio 6')),
      body: Center(child: Text('Contenido del Ejercicio 6')),
    );
  }
}
