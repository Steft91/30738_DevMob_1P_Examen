import 'package:flutter/material.dart';
import 'color_scheme.dart';

class TemaAppbar {
  static const AppBarTheme appBar = AppBarTheme(
    backgroundColor: EsquemaColor.fondo,
    foregroundColor: EsquemaColor.textoPrincipal,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: EsquemaColor.textoPrincipal,
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: EsquemaColor.textoPrincipal),
  );
}
