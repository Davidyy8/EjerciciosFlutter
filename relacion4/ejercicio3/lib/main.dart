import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 3 – Imágenes y Iconos',
      debugShowCheckedModeBanner: false,
      home: ImageIconExample(),
    );
  }
}

class ImageIconExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicio 3'),
        actions: [
          Icon(Icons.home), // Icono de Material Design
          SizedBox(width: 10),
          Icon(FontAwesomeIcons.github, size: 28), // Icono de Font Awesome
          SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen bitmap local
            Image.asset(
              'assets/img/flutter_logo.png',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),

            // Imagen desde URL
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/7/7e/Dart-logo.png',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),

            // Imagen SVG
            SvgPicture.asset(
              'assets/img/dart_logo.svg',
              width: 100,
              height: 100,
              semanticsLabel: 'Dart Logo SVG',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey[50],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.search), // Material
              Icon(FontAwesomeIcons.twitter, size: 28, color: Colors.blue), // Font Awesome
              Icon(Icons.settings), // Material
            ],
          ),
        ),
      ),
    );
  }
}
