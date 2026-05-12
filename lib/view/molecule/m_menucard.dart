import 'package:flutter/material.dart';
import 'package:examen1u1/view/atom/a_card.dart';
import 'package:examen1u1/view/atom/a_label.dart';
import 'package:examen1u1/theme/index.dart';

class MTarjetaMenu extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final IconData icono;
  final VoidCallback onTap;

  const MTarjetaMenu({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.icono,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: ACard(
        child: Row(
          children: [
            Icon(icono, color: EsquemaColor.primario, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ALabel(texto: titulo, estilo: TemaTipografia.subtitulo),
                  const SizedBox(height: 4),
                  ALabel(
                    texto: descripcion,
                    estilo: TemaTipografia.cuerpoSecundario,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: EsquemaColor.textoSecundario,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
