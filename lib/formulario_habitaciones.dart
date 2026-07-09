import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioHabitaciones extends StatefulWidget {
  const FormularioHabitaciones({super.key});

  @override
  State<FormularioHabitaciones> createState() => _FormularioHabitacionesState();
}

class _FormularioHabitacionesState extends State<FormularioHabitaciones> {
  final _formKey = GlobalKey<FormState>();
  final _numeroController = TextEditingController();
  final _pisoController = TextEditingController();
  final _tipoController = TextEditingController();
  final _precioController = TextEditingController();

  void _guardarHabitacion() {
    if (_formKey.currentState!.validate()) {
      bool existe = habitaciones.any(
        (h) => h['numero'] == _numeroController.text.trim(),
      );

      if (existe) {
        mostrarMensaje(
          context,
          'Error: El número de habitación ya existe.',
          esError: true,
        );
        return;
      }

      habitaciones.add({
        'numero': _numeroController.text.trim(),
        'piso': _pisoController.text.trim(),
        'tipo': _tipoController.text.trim(),
        'precio': _precioController.text.trim(),
      });

      mostrarMensaje(context, 'Habitación registrada con éxito.');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Habitaciones')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _numeroController,
                decoration: const InputDecoration(
                  labelText: 'Número de Habitación',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _pisoController,
                decoration: const InputDecoration(labelText: 'Piso / Planta'),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _tipoController,
                decoration: const InputDecoration(
                  labelText: 'Tipo (Individual, Doble, UCI)',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _precioController,
                decoration: const InputDecoration(labelText: 'Precio por Día'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardarHabitacion,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Guardar Habitación',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
