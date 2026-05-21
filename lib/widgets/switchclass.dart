import 'package:flutter/material.dart';

class AimeScreen extends StatefulWidget {
  const AimeScreen({super.key});

  @override
  State<AimeScreen> createState() => _AimeScreenState();
}

// (variables)
class _AimeScreenState extends State<AimeScreen> {
  // Variable booleana
  bool _isTrue = false;

  @override
  Widget build(BuildContext context) {
    //estructura a una pantalla
    return Scaffold(
      appBar: AppBar(
        title: const Text('Switch'),
      ),
      body: Center(
        child: Column(
          // alinea
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(_isTrue ? 'assets/rafa2.jpeg' : 'assets/rafa1.jpeg'),

            const SizedBox(height: 60),

            Transform.scale(
              scale: 3.0,

              // interruptor/switch.
              child: Switch(
                // recibe 'true' se enciende, si recibe 'false' se apaga.
                value: _isTrue,
                onChanged: (val) {
                  setState(() {
                    _isTrue = val; // Actualiza
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}