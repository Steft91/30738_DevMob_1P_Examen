import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ACheckbox extends StatelessWidget {
  final bool valor;
  final String texto;
  final ValueChanged<bool?> onChanged;

  const ACheckbox({
    super.key,
    required this.valor,
    required this.texto,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: valor,
      onChanged: onChanged,
      title: Text(texto, style: TemaTipografia.cuerpo),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}
