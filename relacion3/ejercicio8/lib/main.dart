import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App con Navigation Drawer',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/ejercicio4': (context) => Ejercicio4Page(),
        '/ejercicio5': (context) => Ejercicio5Page(),
        '/ejercicio6': (context) => Ejercicio6Page(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Página de Inicio"),
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Text(
          "Selecciona un ejercicio desde el menú lateral",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menú Principal',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          ListTile(
            leading: Icon(Icons.filter_4),
            title: Text('Ejercicio 4'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/ejercicio4');
            },
          ),
          ListTile(
            leading: Icon(Icons.filter_5),
            title: Text('Ejercicio 5'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/ejercicio5');
            },
          ),
          ListTile(
            leading: Icon(Icons.filter_6),
            title: Text('Ejercicio 6'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/ejercicio6');
            },
          ),
        ],
      ),
    );
  }
}

class Ejercicio4Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ejercicio 4"),
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Text(
          "Contenido del Ejercicio 4",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

class Ejercicio5Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ejercicio 5"),
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Text(
          "Contenido del Ejercicio 5",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

class Ejercicio6Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ejercicio 6"),
      ),
      drawer: AppDrawer(),
      body: Center(
        child: Text(
          "Contenido del Ejercicio 6",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
