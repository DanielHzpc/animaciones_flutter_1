import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool cambiado = false;

  double size = 100;
  Color color = Colors.green;
  double posX = 0;
  double posY = 0;
  double border = 0;

  void cambiarCaja() {
    setState(() {
      if (!cambiado) {
        size = 400;
        color = Colors.blue;
        posX = 220;
        posY = 300;
        border = 30;
        cambiado = true;
      } else {
        size = 100;
        color = Colors.green;
        posX = 0;
        posY = 0;
        border = 0;
        cambiado = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              left: posX,
              top: posY,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(border),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: cambiarCaja,
                  child: const Text("Cambiar"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
