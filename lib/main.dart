import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';
import 'package:examen1u1/view/pages/splash_page.dart';
import 'package:examen1u1/view/pages/boletocompra_page.dart';
import 'package:examen1u1/view/pages/notaventa_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boletos Bus',
      theme: TemaGeneral.temaSpotify,
      home: const SplashPage(),
      routes: {
        '/boletos': (context) => const VistaCompraBoleto(),
        '/notaVentaBoleto': (context) => const VistaNotaVentaBoleto(),
      },
    );
  }
}
