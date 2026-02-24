import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RichText Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/example1': (context) => RichTextExample1(),
        '/example2': (context) => RichTextExample2(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RichText Examples')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/example1'),
              child: Text('Ejemplo 1'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/example2'),
              child: Text('Ejemplo 2'),
            ),
          ],
        ),
      ),
    );
  }
}

// Ejemplo 1: Diferentes estilos en un mismo párrafo
class RichTextExample1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RichText Ejemplo 1')),
      body: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Flutter ',
            style: TextStyle(fontSize: 24, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                  text: 'es ',
                  style: TextStyle(fontStyle: FontStyle.italic, color: Colors.blue)),
              TextSpan(
                  text: 'genial',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
              TextSpan(
                  text: ' para crear apps móviles.',
                  style: TextStyle(decoration: TextDecoration.underline)),
            ],
          ),
        ),
      ),
    );
  }
}

// Ejemplo 2: Diferentes tamaños y colores en palabras clave
class RichTextExample2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RichText Ejemplo 2')),
      body: Center(
        child: RichText(
          text: TextSpan(
            text: 'Aprender ',
            style: TextStyle(fontSize: 22, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                text: 'Flutter ',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: 'y ',
                style: TextStyle(fontSize: 22, color: Colors.black),
              ),
              TextSpan(
                text: 'Dart ',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 26,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextSpan(
                text: 'es divertido!',
                style: TextStyle(fontSize: 22, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
