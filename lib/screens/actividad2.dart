import 'package:flutter/material.dart';

import '../widgets/custom_drawer.dart';

class Actividad2 extends StatelessWidget {
  const Actividad2({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      drawer: const CustomDrawer(),
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Imagen Personal')),
      body: Center(
        // hacemos un child para guardar la imagen y el texto.
        child: Column(
          // Alineamos en el centro.
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 80,
              // Imagen de fondo.
              backgroundImage: AssetImage(
                'assets/images/imagenrepresenta.webp',
              ),
            ),
            const SizedBox(height: 20),
            // Texto con el nombre.
            Text(
              'David Flores Gutiérrez',
              style: theme.textTheme.titleLarge?.copyWith(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
