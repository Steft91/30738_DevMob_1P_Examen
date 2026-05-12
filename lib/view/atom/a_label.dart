import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ALabel extends StatelessWidget {
  final String texto;
  final TextStyle? estilo;
  final TextAlign textAlign;

  const ALabel({
    super.key,
    required this.texto,
    this.estilo,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      textAlign: textAlign,
      style: estilo ?? TemaTipografia.cuerpo,
    );
  }
}
