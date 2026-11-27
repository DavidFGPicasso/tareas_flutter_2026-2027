import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_drawer.dart';

class Actividad12 extends StatefulWidget {
  const Actividad12({super.key});

  @override
  State<Actividad12> createState() => _Actividad12State();
}

class _Actividad12State extends State<Actividad12> {
  int points = 0;
  late String randomName;
  late Color randomColor;
  late Timer _timer;

  final colorNames = ['azul', 'verde', 'naranja'];
  final colorHex = [
    const Color(0xFF0000FF),
    const Color(0xFF00FF00),
    const Color(0xFFFF914D),
  ];

  @override
  void initState() {
    super.initState();
    getRandomPair();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      getRandomPair();
      setState(() {});
    });
  }

  void getRandomPair() {
    final random = Random();
    final index = random.nextInt(colorNames.length);
    randomName = colorNames[index];
    randomColor = colorHex[index];
  }

  String hexToStringConverter(Color hexColor) {
    if (hexColor == const Color(0xFF0000FF)) return 'azul';
    if (hexColor == const Color(0xFF00FF00)) return 'verde';
    return 'naranja';
  }

  void onGiftTap(String name, Color color) {
    final colorToString = hexToStringConverter(color);
    points += (name == colorToString) ? 1 : -1;
    setState(() {});
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text('Colores Aleatorios'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'Puntos: $points',
            style: GoogleFonts.montserrat(
              textStyle: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontSize: 30,
              ),
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () => onGiftTap(randomName, randomColor),
              child: Column(
                children: [
                  Container(width: 120, height: 120, color: randomColor),
                  Text(
                    randomName,
                    style: GoogleFonts.lobster(
                      textStyle: theme.textTheme.headlineSmall?.copyWith(
                        color: randomColor,
                        fontSize: 40,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
