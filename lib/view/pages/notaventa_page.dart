import 'package:examen1u1/theme/index.dart';
import 'package:flutter/material.dart';
import 'package:examen1u1/model/boleto_model.dart';
import 'package:examen1u1/view/molecule/m_resumeboleto.dart';
import 'package:examen1u1/theme/color_scheme.dart';

class VistaNotaVentaBoleto extends StatelessWidget {
  const VistaNotaVentaBoleto({super.key});

  @override
  Widget build(BuildContext context) {
    final boleto = ModalRoute.of(context)!.settings.arguments as BoletoModelo;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Nota de venta'),
        backgroundColor: EsquemaColor.primarioOscuro,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            MResumenNotaBoleto(boleto: boleto),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}
