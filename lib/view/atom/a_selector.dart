import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ASelector extends StatelessWidget {
  final String label;
  final String? valor;
  final List<String> opciones;
  final ValueChanged<String?> onChanged;
  final IconData? icono;

  const ASelector({
    super.key,
    required this.label,
    required this.valor,
    required this.opciones,
    required this.onChanged,
    this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valor,
      dropdownColor: Colors.white,
      style: const TextStyle(color: Colors.black, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icono != null ? Icon(icono) : null,
        filled: true,
        fillColor: Colors.white,
        labelStyle: const TextStyle(color: Colors.black54),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: EsquemaColor.borde),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: EsquemaColor.primario,
            width: 1.5,
          ),
        ),
      ),
      items: opciones.map((opcion) {
        return DropdownMenuItem<String>(value: opcion, child: Text(opcion));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
