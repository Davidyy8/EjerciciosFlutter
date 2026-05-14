import 'package:flutter/material.dart';

void main() {
  runApp(const RowColumn1App());
}

class RowColumn1App extends StatelessWidget {
  const RowColumn1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RowColumnHome(),
    );
  }
}

class RowColumnHome extends StatelessWidget {
  const RowColumnHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("rowcolumn1"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [

          // Parte superior
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.blueGrey,
              child: const Center(
                child: Text(
                  "Header",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20),
                ),
              ),
            ),
          ),

          // Parte inferior con Row
          Expanded(
            flex: 3,
            child: Row(
              children: [

                Expanded(
                  child: Container(
                    color: Colors.orange,
                    child: const Center(child: Text("Left")),
                  ),
                ),

                Expanded(
                  child: Container(
                    color: Colors.purple,
                    child: const Center(child: Text("Right")),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(
              icon: Icon(Icons.info), label: "Info"),
        ],
      ),
    );
  }
}
