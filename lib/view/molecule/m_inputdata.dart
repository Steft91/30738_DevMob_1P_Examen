import 'package:flutter/material.dart';
import 'package:examen1u1/view/atom/a_label.dart';
import 'package:examen1u1/view/atom/a_textfield.dart';
import 'package:examen1u1/theme/index.dart';

class MIngresoDato extends StatelessWidget {
  final String titulo;
  final String label;
  final String? hint;
  final IconData? icono;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const MIngresoDato({
    super.key,
    required this.titulo,
    required this.label,
    required this.controller,
    this.hint,
    this.icono,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ALabel(texto: titulo, estilo: TemaTipografia.cuerpoSecundario),
        const SizedBox(height: 8),
        ATextField(
          controller: controller,
          label: label,
          hint: hint,
          icono: icono,
          keyboardType: keyboardType,
        ),
      ],
    );
  }
}
