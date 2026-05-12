import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ARadioButton<T> extends StatelessWidget {
  final T valor;
  final T grupo;
  final String texto;
  final ValueChanged<T?> onChanged;

  const ARadioButton({
    super.key,
    required this.valor,
    required this.grupo,
    required this.texto,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile<T>(
      value: valor,
      groupValue: grupo,
      onChanged: onChanged,
      title: Text(texto, style: TemaTipografia.cuerpo),
      contentPadding: EdgeInsets.zero,
    );
  }
}
