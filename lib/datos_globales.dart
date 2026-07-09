import 'package:flutter/material.dart';

List<Map<String, String>> habitaciones = [];
List<Map<String, String>> pacientes = [];
List<Map<String, String>> medicos = [];
List<Map<String, String>> citas = [];

void mostrarMensaje(
  BuildContext context,
  String mensaje, {
  bool esError = false,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(mensaje),
      backgroundColor: esError ? Colors.red : Colors.green,
    ),
  );
}
