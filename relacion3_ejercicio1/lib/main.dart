import 'package:flutter/material.dart';

void main() {
  runApp(const FloatingActionButton1());
}

class FloatingActionButton1 extends StatelessWidget {
  const FloatingActionButton1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int contador = 0;

  void incrementar() {
    setState(() {
      contador++;
    });
  }

  // ---------------- MODAL BOTTOM SHEET ----------------

  void mostrarModalBottomSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: true,
      enableDrag: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: ListView(
                controller: scrollController,
                children: [
                  const Text(
                    "Modal BottomSheet",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  const Text("Aquí puedo poner opciones, filtros o un formulario."),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cerrar"),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ---------------- PERSISTENT BOTTOM SHEET ----------------

  void mostrarPersistentBottomSheet() {
    Scaffold.of(context).showBottomSheet(
      (context) {
        return BottomSheet(
          onClosing: () {
            print("BottomSheet se está cerrando");
          },
          onDragStart: (details) {
            print("Empezó a arrastrar");
          },
          builder: (context) {
            return Container(
              color: Colors.blue[100],
              height: 200,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  Text(
                    "Persistent BottomSheet",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text("Este permanece mientras interactúo con la app.")
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("floatingActionButton1"),
        backgroundColor: Colors.blue,
      ),

      body: Builder(
        builder: (context) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  "Contador: $contador",
                  style: const TextStyle(fontSize: 22),
                ),

                const SizedBox(height: 30),

                const Text("Tipos de FloatingActionButton:"),

                const SizedBox(height: 10),

                FloatingActionButton.small(
                  heroTag: "small",
                  onPressed: () {},
                  child: const Icon(Icons.add),
                ),

                const SizedBox(height: 10),

                FloatingActionButton(
                  heroTag: "medium",
                  onPressed: () {},
                  child: const Icon(Icons.add),
                ),

                const SizedBox(height: 10),

                FloatingActionButton.large(
                  heroTag: "large",
                  onPressed: () {},
                  child: const Icon(Icons.add),
                ),

                const SizedBox(height: 10),

                FloatingActionButton.extended(
                  heroTag: "extended",
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Extended"),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: mostrarModalBottomSheet,
                  child: const Text("Mostrar Modal BottomSheet"),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: mostrarPersistentBottomSheet,
                  child: const Text("Mostrar Persistent BottomSheet"),
                ),
              ],
            ),
          );
        }
      ),

      // FAB incrustado en el centro
      floatingActionButton: FloatingActionButton(
        onPressed: incrementar,
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Icon(Icons.menu),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20),
                child: Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
