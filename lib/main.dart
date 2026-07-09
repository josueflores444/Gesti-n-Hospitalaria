import 'package:flutter/material.dart';
import 'menu_principal.dart';

void main() {
  runApp(const MiHospitalApp());
}

class MiHospitalApp extends StatelessWidget {
  const MiHospitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión Hospitalaria',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MenuPrincipal(),
    );
  }
}