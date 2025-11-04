import 'package:flutter/material.dart';
import 'package:gatos_personales/presentation/screens/Home.dart';
import 'package:gatos_personales/presentation/screens/crearGasto.dart';

class dash extends StatelessWidget {
  const dash({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestión de Gastos',
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/crearGasto': (context) => const crearGasto(),
      },
    );
  }
}
