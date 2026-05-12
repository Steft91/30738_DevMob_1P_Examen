import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';
import 'package:examen1u1/view/atom/a_button.dart';
import 'package:examen1u1/controller/boleto_controller.dart';
import 'package:examen1u1/view/molecule/m_formsection.dart';

class VistaCompraBoleto extends StatefulWidget {
  const VistaCompraBoleto({super.key});

  @override
  State<VistaCompraBoleto> createState() => _VistaCompraBoletoState();
}

class _VistaCompraBoletoState extends State<VistaCompraBoleto> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController boletosController = TextEditingController();

  final BoletoControlador controlador = BoletoControlador();

  String? rutaSeleccionada;
  String? tipoSeleccionado;

  void generarNotaVenta() {
    String? error = controlador.validarCampos(
      nombrePasajero: nombreController.text,
      ruta: rutaSeleccionada ?? '',
      tipoPasajero: tipoSeleccionado ?? '',
      numeroBoletosTexto: boletosController.text,
    );

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    final boleto = controlador.calcularBoleto(
      nombrePasajero: nombreController.text,
      ruta: rutaSeleccionada!,
      tipoPasajero: tipoSeleccionado!,
      numeroBoletosTexto: boletosController.text,
    );

    Navigator.pushNamed(context, '/notaVentaBoleto', arguments: boleto);
  }

  void limpiar() {
    nombreController.clear();
    boletosController.clear();

    setState(() {
      rutaSeleccionada = null;
      tipoSeleccionado = null;
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    boletosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Compra de boletos'),
        backgroundColor: EsquemaColor.primarioOscuro,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              'Datos del pasajero',
              style: TextStyle(
                color: Color.fromARGB(255, 79, 113, 151),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Complete la información para generar la nota de venta.',
              style: TextStyle(color: Colors.black54, fontSize: 15),
            ),

            const SizedBox(height: 24),

            MFormularioBoleto(
              nombreController: nombreController,
              boletosController: boletosController,
              rutaSeleccionada: rutaSeleccionada,
              tipoSeleccionado: tipoSeleccionado,
              onRutaChanged: (valor) {
                setState(() {
                  rutaSeleccionada = valor;
                });
              },
              onTipoChanged: (valor) {
                setState(() {
                  tipoSeleccionado = valor;
                });
              },
            ),

            const SizedBox(height: 24),

            if (rutaSeleccionada != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: EsquemaColor.celeste.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: EsquemaColor.primario),
                ),
                child: Text(
                  controlador.obtenerTarifaDescripcion(rutaSeleccionada!),
                  style: TemaTipografia.cuerpoSecundario.copyWith(
                    color: EsquemaColor.primarioOscuro,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

            if (rutaSeleccionada != null) const SizedBox(height: 10),

            if (tipoSeleccionado != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: EsquemaColor.acento.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: EsquemaColor.secundario),
                ),
                child: Text(
                  controlador.obtenerDescripcionDescuento(tipoSeleccionado!),
                  style: TemaTipografia.cuerpoSecundario.copyWith(
                    color: EsquemaColor.secundario,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

            const SizedBox(height: 24),

            ABoton(texto: 'Generar nota de venta', onPressed: generarNotaVenta),

            const SizedBox(height: 12),

            ABoton(
              texto: 'Limpiar datos',
              esPrincipal: false,
              onPressed: limpiar,
            ),
          ],
        ),
      ),
    );
  }
}
