import 'package:flutter/material.dart';

void main() {
  runApp(const Column1App());
}

class Column1App extends StatelessWidget {
  const Column1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColumnHome(),
    );
  }
}

class ColumnHome extends StatelessWidget {
  const ColumnHome({super.key});

  Widget buildItem(String texto, Color color) {
    return Container(
      width: 150,
      height: 70,
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, Colors.black26],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          texto,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("column1"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildItem("Elemento A", Colors.blue),
            buildItem("Elemento B", Colors.green),
            buildItem("Elemento C", Colors.red),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Perfil"),
          BottomNavigationBarItem(
              icon: Icon(Icons.message), label: "Mensajes"),
        ],
      ),
    );
  }
}
