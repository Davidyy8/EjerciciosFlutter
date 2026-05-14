import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: Text('Stack Avanzado'),
        backgroundColor: Colors.greenAccent[400],
      ),
      body: Center(
        child: SizedBox(
          width: 320,
          height: 320,
          child: Stack(
            children: <Widget>[

              //  Contenedor base con sombra y bordes redondeados
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 15,
                      offset: Offset(5, 5),
                    )
                  ],
                ),
              ),

              //  Contenedor posicionado con opacidad
              Positioned(
                top: 25,
                left: 25,
                child: Opacity(
                  opacity: 0.8,
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              //  Contenedor rotado
              Positioned(
                bottom: 40,
                right: 40,
                child: Transform.rotate(
                  angle: 0.5, // Radianes
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.deepPurpleAccent],
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ),

              // Contenedor escalado
              Positioned(
                top: 100,
                left: 100,
                child: Transform.scale(
                  scale: 0.7,
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ));
}
