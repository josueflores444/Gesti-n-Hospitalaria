import 'package:flutter/material.dart';
import 'formulario_pacientes.dart';
import 'formulario_medicos.dart';
import 'formulario_citas.dart';
import 'listado_citas.dart';
import 'informacion.dart';
import 'formulario_habitaciones.dart';
import 'listado_habitaciones.dart';

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital - Menú Principal'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        key: const Key('menu_padding'),
        child: ListView(
          children: [
            _crearBotonMenu(
              context,
              'Registro de Pacientes',
              Icons.person_add,
              const FormularioPacientes(),
            ),
            _crearBotonMenu(
              context,
              'Registro de Médicos',
              Icons.medical_services,
              const FormularioMedicos(),
            ),
            _crearBotonMenu(
              context,
              'Registro de Citas',
              Icons.calendar_month,
              const FormularioCitas(),
            ),
            _crearBotonMenu(
              context,
              'Registro de Habitaciones',
              Icons.hotel,
              const FormularioHabitaciones(),
            ),
            _crearBotonMenu(
              context,
              'Listado de Citas',
              Icons.list_alt,
              const ListadoCitas(),
            ),
            _crearBotonMenu(
              context,
              'Listado de Habitaciones',
              Icons.list,
              const ListadoHabitaciones(),
            ),
            _crearBotonMenu(
              context,
              'Información del Sistema',
              Icons.info,
              const InformacionSistema(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearBotonMenu(
    BuildContext context,
    String titulo,
    IconData icono,
    Widget pantallaDestino,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icono, color: Colors.blue, size: 30),
        title: Text(
          titulo,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => pantallaDestino),
          );
        },
      ),
    );
  }
}
