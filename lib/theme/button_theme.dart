import 'package:flutter/material.dart';
import 'package:examen1u1/theme/color_scheme.dart';
import 'typography_theme.dart';

class TemaBotones {
  static final ButtonStyle botonPrincipal = ElevatedButton.styleFrom(
    backgroundColor: EsquemaColor.primario,
    foregroundColor: Colors.black,
    textStyle: TemaTipografia.boton,
    elevation: 0,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  );

  static final ButtonStyle botonSecundario = OutlinedButton.styleFrom(
    foregroundColor: EsquemaColor.textoPrincipal,
    side: const BorderSide(color: EsquemaColor.borde, width: 1.2),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  );
}
