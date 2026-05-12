import 'package:flutter/material.dart';
import 'color_scheme.dart';

class TemaGeneral {
  static ThemeData temaSpotify = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: EsquemaColor.fondo,
    primaryColor: EsquemaColor.primario,

    colorScheme: const ColorScheme.light(
      primary: EsquemaColor.primario,
      secondary: EsquemaColor.secundario,
      surface: EsquemaColor.card,
      error: EsquemaColor.error,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: EsquemaColor.primarioOscuro,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: EsquemaColor.secundario,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: EsquemaColor.primarioOscuro,
        side: const BorderSide(color: EsquemaColor.primarioOscuro, width: 1.2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      labelStyle: const TextStyle(color: EsquemaColor.textoSecundario),
      hintStyle: const TextStyle(color: EsquemaColor.textoDeshabilitado),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.borde),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: EsquemaColor.primario, width: 1.5),
      ),
    ),

    cardTheme: CardThemeData(
      color: EsquemaColor.card,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
    ),
  );
}
