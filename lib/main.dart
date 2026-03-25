import 'package:flutter/material.dart';
import 'pantalla_login.dart';
import 'panel_odontologo.dart';
import 'panel_paciente.dart';

void main() {
  runApp(const DentaSyncApp());
}

class DentaSyncApp extends StatelessWidget {
  const DentaSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DentaSync',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/inicio',
      routes: {
        '/inicio': (context) => const PantallaLogin(),
        '/paciente/inicio': (context) => const PanelPaciente(),
        '/odontologo/inicio': (context) => const PanelOdontologo(),
      },
    );
  }
}