import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_drawer.dart';

class Actividad10 extends StatefulWidget {
  const Actividad10({super.key});

  @override
  State<Actividad10> createState() => _Actividad10State();
}

class _Actividad10State extends State<Actividad10> {
  int _contador = 0;

  void _incrementarContador() {
    setState(() {
      _contador++;
    });
  }

  void _restarContador() {
    setState(() {
      _contador--;
    });
  }

  void _reiniciarContador() {
    setState(() {
      _contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    final Color primaryColor =
        Theme.of(context).colorScheme.primary;

    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text('Contador de clics'),
        backgroundColor: primaryColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Center(
        child: Text(
          'Has hecho clic $_contador veces',
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'restar-contador',
            onPressed: _restarContador,
            tooltip: 'Restar',
            backgroundColor: Colors.redAccent,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'reiniciar-contador',
            onPressed: _reiniciarContador,
            tooltip: 'Reiniciar',
            backgroundColor: Colors.grey,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'incrementar-contador',
            onPressed: _incrementarContador,
            tooltip: 'Incrementar',
            backgroundColor: primaryColor,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}