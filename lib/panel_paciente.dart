import 'package:flutter/material.dart';

class PanelPaciente extends StatelessWidget {
  const PanelPaciente({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Salud Dental'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.calendar_month, size: 80, color: Colors.teal),
            Text('Próximas Citas (Vista Paciente)'),
          ],
        ),
      ),
    );
  }
}