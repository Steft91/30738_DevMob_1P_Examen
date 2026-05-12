import 'package:flutter/material.dart';
import 'color_scheme.dart';

class TemaFondo {
  static const BoxDecoration fondoPrincipal = BoxDecoration(
    color: EsquemaColor.fondo,
  );

  static const BoxDecoration fondoGradiente = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFFFE0B2), // naranja claro
        Color(0xFFFFF3E0), // fondo suave
        Color(0xFFFFFFFF), // blanco
      ],
    ),
  );

  static const BoxDecoration fondoSuave = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFE0B2), Color(0xFFFFF3E0), Color(0xFFFFFFFF)],
    ),
  );
}
