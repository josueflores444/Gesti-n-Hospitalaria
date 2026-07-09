import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioMedicos extends StatefulWidget {
  const FormularioMedicos({super.key});

  @override
  State<FormularioMedicos> createState() => _FormularioMedicosState();
}

class _FormularioMedicosState extends State<FormularioMedicos> {
  final _formKey = GlobalKey<FormState>();
  final _codigoController = TextEditingController();
  final _nombreController = TextEditingController();
  final _especialidadController = TextEditingController();
  final _telefonoController = TextEditingController();

  void _guardarMedico() {
    if (_formKey.currentState!.validate()) {
      bool existe = medicos.any(
        (m) => m['codigo'] == _codigoController.text.trim(),
      );

      if (existe) {
        mostrarMensaje(
          context,
          'Error: El código de médico ya se encuentra registrado.',
          esError: true,
        );
        return;
      }

      medicos.add({
        'codigo': _codigoController.text.trim(),
        'nombre': _nombreController.text.trim(),
        'especialidad': _especialidadController.text.trim(),
        'telefono': _telefonoController.text.trim(),
      });

      mostrarMensaje(context, 'Médico registrado con éxito.');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Médicos')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _codigoController,
                decoration: const InputDecoration(
                  labelText: 'Código del Médico',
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
                controller: _especialidadController,
                decoration: const InputDecoration(labelText: 'Especialidad'),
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
                onPressed: _guardarMedico,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Guardar Médico',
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
