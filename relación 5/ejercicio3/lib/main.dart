import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // En lugar de MaterialApp, usamos CupertinoApp
    return const CupertinoApp(
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: CupertinoHomePage(),
    );
  }
}

class CupertinoHomePage extends StatefulWidget {
  const CupertinoHomePage({super.key});

  @override
  State<CupertinoHomePage> createState() => _CupertinoHomePageState();
}

class _CupertinoHomePageState extends State<CupertinoHomePage> {
  bool _switchValue = false;

  @override
  Widget build(BuildContext context) {
    // Scaffold de iOS se llama CupertinoPageScaffold
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('iOS Style App'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Esto parece un iPhone',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              // Botón estilo iOS
              CupertinoButton.filled(
                child: const Text('Botón iOS'),
                onPressed: () {
                  _showAlertDialog(context);
                },
              ),
              const SizedBox(height: 20),
              // Switch estilo iOS
              CupertinoSwitch(
                value: _switchValue,
                onChanged: (value) {
                  setState(() {
                    _switchValue = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Alerta nativa de iOS
  void _showAlertDialog(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Alerta'),
        content: const Text('¿Te gusta el diseño de iOS?'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('Sí'),
          ),
        ],
      ),
    );
  }
}