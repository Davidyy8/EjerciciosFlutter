import 'package:flutter/material.dart';

void main() {
  runApp(const AppConTabBar());
}

class AppConTabBar extends StatelessWidget {
  const AppConTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 4 – TabBarView',
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4, // Ahora 4 pestañas
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Ejemplo TabBarView'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: 'Inicio'),
                Tab(icon: Icon(Icons.star), text: 'Favoritos'),
                Tab(icon: Icon(Icons.settings), text: 'Ajustes'),
                Tab(icon: Icon(Icons.info), text: 'Información'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              MiContenidoInicio(),
              MiContenidoFavoritos(),
              MiContenidoAjustes(),
              MiContenidoInformacion(),
            ],
          ),
        ),
      ),
    );
  }
}

// StatelessWidgets personalizados para cada pestaña

class MiContenidoInicio extends StatelessWidget {
  const MiContenidoInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.home, size: 80, color: Colors.blue),
          SizedBox(height: 20),
          Text(
            'Bienvenido a la pestaña de Inicio',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Text(
            'Aquí puedes ver un resumen de tu app y contenido principal.',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class MiContenidoFavoritos extends StatelessWidget {
  const MiContenidoFavoritos({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.star, size: 80, color: Colors.amber),
          SizedBox(height: 20),
          Text(
            'Tus Favoritos',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            'Aquí se mostrarán los elementos que has marcado como favoritos.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class MiContenidoAjustes extends StatelessWidget {
  const MiContenidoAjustes({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.settings, size: 80, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            'Ajustes',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            'Modifica tus preferencias y configura tu aplicación a tu gusto.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class MiContenidoInformacion extends StatelessWidget {
  const MiContenidoInformacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.info, size: 80, color: Colors.green),
          SizedBox(height: 20),
          Text(
            'Información',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            'En esta sección puedes encontrar información relevante sobre la app.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
