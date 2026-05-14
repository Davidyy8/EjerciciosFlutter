import 'package:flutter/cupertino.dart';
import 'package:cupertino_native/cupertino_native.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: NativeExamplePage(),
    );
  }
}

class NativeExamplePage extends StatefulWidget {
  const NativeExamplePage({super.key});

  @override
  State<NativeExamplePage> createState() => _NativeExamplePageState();
}

class _NativeExamplePageState extends State<NativeExamplePage> {
  // Ahora sí vamos a usar estas variables
  bool _notificaciones = true;
  bool _modoAvion = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Native Example'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // HE QUITADO EL 'const' DE AQUÍ ABAJO:
            CupertinoListSection(
              header: const Text('CONTROLES NATIVOS'),
              children: [
                CupertinoListTile(
                  title: const Text('Activar notificaciones'),
                  trailing: CupertinoSwitch(
                    value: _notificaciones, // Usamos la variable
                    onChanged: (bool value) {
                      setState(() {
                        _notificaciones = value; // Actualizamos el estado
                      });
                    },
                  ),
                ),
                CupertinoListTile(
                  title: const Text('Modo avión'),
                  trailing: CupertinoSwitch(
                    value: _modoAvion, // Usamos la variable
                    onChanged: (bool value) {
                      setState(() {
                        _modoAvion = value; // Actualizamos el estado
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}