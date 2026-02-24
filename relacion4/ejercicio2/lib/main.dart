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
      home: PricingExample(),
    );
  }
}

class PricingExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('RichText – Precio Rebajado')),
      body: Center(
        child: RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 18),
            children: [
              TextSpan(text: "Precio: "),
              // Precio anterior con tachado
              TextSpan(
                text: "\$99.99",
                style: TextStyle(
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              TextSpan(text: "  "),
              // Precio actual rebajado
              TextSpan(
                text: "\$49.99",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
