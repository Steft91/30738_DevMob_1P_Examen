import 'package:flutter/material.dart';
import 'package:examen1u1/view/atom/a_textfield.dart';
import 'package:examen1u1/view/atom/a_selector.dart';

class MFormularioBoleto extends StatelessWidget {
  final TextEditingController nombreController;
  final TextEditingController boletosController;
  final String? rutaSeleccionada;
  final String? tipoSeleccionado;
  final ValueChanged<String?> onRutaChanged;
  final ValueChanged<String?> onTipoChanged;

  const MFormularioBoleto({
    super.key,
    required this.nombreController,
    required this.boletosController,
    required this.rutaSeleccionada,
    required this.tipoSeleccionado,
    required this.onRutaChanged,
    required this.onTipoChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ATextField(
          controller: nombreController,
          label: 'Nombre del pasajero',
          hint: 'Ejemplo: Ana Pérez',
          icono: Icons.person,
        ),

        const SizedBox(height: 16),

        ASelector(
          label: 'Ruta',
          valor: rutaSeleccionada,
          icono: Icons.route,
          opciones: const [
            'Latacunga-Quito',
            'Latacunga-Ambato',
            'Latacunga-Guayaquil',
          ],
          onChanged: onRutaChanged,
        ),

        const SizedBox(height: 16),

        ASelector(
          label: 'Tipo de pasajero',
          valor: tipoSeleccionado,
          icono: Icons.badge,
          opciones: const ['Normal', 'Estudiante', 'Tercera edad'],
          onChanged: onTipoChanged,
        ),

        const SizedBox(height: 16),

        ATextField(
          controller: boletosController,
          label: 'Número de boletos',
          hint: 'Ejemplo: 2',
          icono: Icons.confirmation_number,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}
