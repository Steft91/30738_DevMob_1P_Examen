import 'package:flutter/material.dart';
import 'package:examen1u1/view/molecule/m_menucard.dart';
import 'package:examen1u1/view/pages/boletocompra_page.dart';
import 'package:examen1u1/theme/index.dart';

class MenuPagina extends StatelessWidget {
  const MenuPagina({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CalculaPro',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Plantilla MVC',
              style: TextStyle(
                fontSize: 12,
                color: EsquemaColor.textoSecundario,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.directions_bus_outlined,
                color: EsquemaColor.primario,
              ),
            ),
          ),
        ],
      ),

      body: Container(
        decoration: TemaFondo.fondoGradiente,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              const Text('Menú principal', style: TemaTipografia.tituloGrande),
              const SizedBox(height: 8),
              const Text(
                'Seleccione una opción para resolver el ejercicio.',
                style: TemaTipografia.cuerpoSecundario,
              ),
              const SizedBox(height: 24),

              MTarjetaMenu(
                titulo: 'Ejercicio principal',
                descripcion: 'Ingreso de datos, cálculo y resultado.',
                icono: Icons.calculate,
                onTap: () {
                  Navigator.pushNamed(context, '/boletos');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
