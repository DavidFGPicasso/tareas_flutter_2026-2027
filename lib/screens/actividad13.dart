import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../widgets/custom_drawer.dart';

class Actividad13 extends StatefulWidget {
  const Actividad13({super.key});

  @override
  State<Actividad13> createState() => _Actividad13State();
}

class _Actividad13State extends State<Actividad13> {
  
  int points = 0;
  double imageX = 100;
  double imageY = 100;
  late Timer _timer;
  bool _tapped = false;
  final imageSize = 100.0;

  @override
  void initState() {
    super.initState();
    startGameLoop();
  }

  void startGameLoop() {
    // Cada segundo mueve la estrella y penaliza si no se ha pulsado.
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_tapped) {
        points -= 2;
      }
      _tapped = false;
      setRandomPosition();
      setState(() {});
    });
  }

  void setRandomPosition() {
    // Limita las coordenadas al espacio visible debajo del AppBar.
    final screenSize = MediaQuery.of(context).size;
    final maxX = max(0.0, screenSize.width - imageSize);
    final maxY = max(
      0.0,
      screenSize.height -
          imageSize -
          kToolbarHeight -
          MediaQuery.of(context).padding.top,
    );

    final random = Random();
    imageX = random.nextDouble() * maxX;
    imageY = random.nextDouble() * maxY;
  }

  void onImageTap() {
    // Un toque suma un punto y evita la penalización del siguiente segundo.
    _tapped = true;
    points += 1;
    setState(() {});
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text('Imagen Aleatoria'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Stack(
        children: [
          Positioned(
            top: imageY,
            left: imageX,
            child: GestureDetector(
              onTap: onImageTap,
              child: Icon(Icons.star, size: imageSize, color: Colors.amber),
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Text(
              'Puntos: $points',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
