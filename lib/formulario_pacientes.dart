import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioPacientes extends StatefulWidget {
  const FormularioPacientes({super.key});

  @override
  State<FormularioPacientes> createState() => _FormularioPacientesState();
}

class _FormularioPacientesState extends State<FormularioPacientes> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nombreController = TextEditingController();
  final _edadController = TextEditingController();
  final _sexoController = TextEditingController();
  final _telefonoController = TextEditingController();

  void _guardarPaciente() {
    if (_formKey.currentState!.validate()) {
      bool existe = pacientes.any(
        (p) => p['identidad'] == _idController.text.trim(),
      );

      if (existe) {
        mostrarMensaje(
          context,
          'Error: Ya existe un paciente con esta identidad.',
          esError: true,
        );
        return;
      }

      pacientes.add({
        'identidad': _idController.text.trim(),
        'nombre': _nombreController.text.trim(),
        'edad': _edadController.text.trim(),
        'sexo': _sexoController.text.trim(),
        'telefono': _telefonoController.text.trim(),
      });

      mostrarMensaje(context, 'Paciente registrado con éxito.');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Pacientes')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _idController,
                decoration: const InputDecoration(
                  labelText: 'Número de Identidad',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre Completo'),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _edadController,
                decoration: const InputDecoration(labelText: 'Edad'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Campo obligatorio';
                  if (int.tryParse(value) == null)
                    return 'Debe ser un valor numérico';
                  return null;
                },
              ),
              TextFormField(
                controller: _sexoController,
                decoration: const InputDecoration(labelText: 'Sexo'),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _telefonoController,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardarPaciente,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Guardar Paciente',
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
