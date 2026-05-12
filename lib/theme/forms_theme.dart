import 'package:flutter/material.dart';
import 'color_scheme.dart';

class TemaFormularios {
  static InputDecoration inputDecoration({
    required String label,
    String? hint,
    IconData? icono,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: icono != null
          ? Icon(icono, color: EsquemaColor.textoSecundario)
          : null,
      filled: true,
      fillColor: EsquemaColor.card,
      labelStyle: const TextStyle(color: EsquemaColor.textoSecundario),
      hintStyle: const TextStyle(color: EsquemaColor.textoDeshabilitado),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.borde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.primario, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.error, width: 1.5),
      ),
    );
  }
}
