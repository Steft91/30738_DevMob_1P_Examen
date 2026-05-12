import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';
import 'package:examen1u1/model/boleto_model.dart';

class MResumenNotaBoleto extends StatelessWidget {
  final BoletoModelo boleto;

  const MResumenNotaBoleto({super.key, required this.boleto});

  String dinero(double valor) {
    return '\$${valor.toStringAsFixed(2)}';
  }

  Widget fila(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo, style: TemaTipografia.cuerpoSecundario),
          Text(valor, style: TemaTipografia.cuerpo),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: EsquemaColor.borde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nota de venta',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          fila('Pasajero:', boleto.nombrePasajero),
          fila('Ruta:', boleto.ruta),
          fila('Tipo:', boleto.tipoPasajero),
          fila('Boletos:', boleto.numeroBoletos.toString()),

          const Divider(height: 28),

          fila('Subtotal:', dinero(boleto.subtotal)),
          fila('Descuento:', dinero(boleto.descuento)),
          fila('IVA 15%:', dinero(boleto.iva)),

          const Divider(height: 28),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total:',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                dinero(boleto.total),
                style: const TextStyle(
                  color: Color(0xFFF57C00),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
