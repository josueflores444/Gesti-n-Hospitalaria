import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioCitas extends StatefulWidget {
  const FormularioCitas({super.key});

  @override
  State<FormularioCitas> createState() => _FormularioCitasState();
}

class _FormularioCitasState extends State<FormularioCitas> {
  final _formKey = GlobalKey<FormState>();
  final _codigoCitaController = TextEditingController();
  final _pacienteController = TextEditingController();
  final _medicoController = TextEditingController();
  final _fechaController = TextEditingController();
  final _horaController = TextEditingController();
  final _motivoController = TextEditingController();

  void _guardarCita() {
    if (_formKey.currentState!.validate()) {
      bool existe = citas.any(
        (c) => c['codigo'] == _codigoCitaController.text.trim(),
      );

      if (existe) {
        mostrarMensaje(
          context,
          'Error: Este código de cita ya existe.',
          esError: true,
        );
        return;
      }

      citas.add({
        'codigo': _codigoCitaController.text.trim(),
        'paciente': _pacienteController.text.trim(),
        'medico': _medicoController.text.trim(),
        'fecha': _fechaController.text.trim(),
        'hora': _horaController.text.trim(),
        'motivo': _motivoController.text.trim(),
      });

      mostrarMensaje(context, 'Cita programada con éxito.');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Citas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _codigoCitaController,
                decoration: const InputDecoration(
                  labelText: 'Código de la Cita',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _pacienteController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Paciente',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _medicoController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Médico',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _fechaController,
                decoration: const InputDecoration(
                  labelText: 'Fecha (DD/MM/AAAA)',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _horaController,
                decoration: const InputDecoration(labelText: 'Hora (HH:MM)'),
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: _motivoController,
                decoration: const InputDecoration(
                  labelText: 'Motivo de la Consulta',
                ),
                maxLines: 2,
                validator: (value) =>
                    value!.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardarCita,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Agendar Cita',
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
