import 'package:flutter/material.dart';
import 'package:examen1u1/theme/color_scheme.dart';

class TemaTipografia {
  static const TextStyle tituloGrande = TextStyle(
    color: EsquemaColor.primarioOscuro,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle titulo = TextStyle(
    color: EsquemaColor.primarioOscuro,
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subtitulo = TextStyle(
    color: EsquemaColor.primarioOscuro,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle cuerpo = TextStyle(
    color: EsquemaColor.textoPrincipal,
    fontSize: 15,
  );

  static const TextStyle cuerpoSecundario = TextStyle(
    color: EsquemaColor.textoSecundario,
    fontSize: 14,
  );

  static const TextStyle boton = TextStyle(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle error = TextStyle(
    color: EsquemaColor.error,
    fontSize: 13,
  );
}
