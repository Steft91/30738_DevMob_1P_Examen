import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ATextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icono;
  final TextInputType keyboardType;
  final bool obscureText;

  const ATextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icono,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: TemaTipografia.cuerpo,
      decoration: TemaFormularios.inputDecoration(
        label: label,
        hint: hint,
        icono: icono,
      ),
    );
  }
}
