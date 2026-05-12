import 'package:examen1u1/model/boleto_model.dart';

class BoletoControlador {
  String? validarCampos({
    required String nombrePasajero,
    required String ruta,
    required String tipoPasajero,
    required String numeroBoletosTexto,
  }) {
    String nombre = nombrePasajero.trim();
    String boletosTexto = numeroBoletosTexto.trim();

    if (nombre.isEmpty) {
      return 'Ingrese el nombre del pasajero.';
    }

    if (!_validarNombre(nombre)) {
      return 'El nombre solo debe contener letras, espacios, tildes y ñ.';
    }

    if (ruta.trim().isEmpty) {
      return 'Seleccione una ruta.';
    }

    if (tipoPasajero.trim().isEmpty) {
      return 'Seleccione el tipo de pasajero.';
    }

    if (boletosTexto.isEmpty) {
      return 'Ingrese el número de boletos.';
    }

    if (!RegExp(r'^\d+$').hasMatch(boletosTexto)) {
      return 'El número de boletos solo debe contener números enteros.';
    }

    int numeroBoletos = int.parse(boletosTexto);

    if (numeroBoletos <= 0) {
      return 'El número de boletos debe ser mayor a cero.';
    }

    return null;
  }

  bool _validarNombre(String nombre) {
    final RegExp regexNombre = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s]+$');

    return regexNombre.hasMatch(nombre);
  }

  double obtenerTarifaRuta(String ruta) {
    switch (ruta) {
      case 'Latacunga-Quito':
        return 3.50;
      case 'Latacunga-Ambato':
        return 2.50;
      case 'Latacunga-Guayaquil':
        return 8.00;
      default:
        return 0.00;
    }
  }

  double obtenerPorcentajeDescuento(String tipoPasajero) {
    switch (tipoPasajero) {
      case 'Normal':
        return 0.00;
      case 'Estudiante':
        return 0.30;
      case 'Tercera edad':
        return 0.50;
      default:
        return 0.00;
    }
  }

  String obtenerDescripcionDescuento(String tipoPasajero) {
    switch (tipoPasajero) {
      case 'Normal':
        return 'Pasajero normal: no aplica descuento.';
      case 'Estudiante':
        return 'Pasajero estudiante: aplica 30% de descuento.';
      case 'Tercera edad':
        return 'Pasajero de tercera edad: aplica 50% de descuento.';
      default:
        return 'Seleccione un tipo de pasajero para ver el descuento.';
    }
  }

  String obtenerTarifaDescripcion(String ruta) {
    double tarifa = obtenerTarifaRuta(ruta);

    if (tarifa == 0.00) {
      return 'Seleccione una ruta para ver la tarifa.';
    }

    return 'Tarifa base de la ruta: \$${tarifa.toStringAsFixed(2)}';
  }

  BoletoModelo calcularBoleto({
    required String nombrePasajero,
    required String ruta,
    required String tipoPasajero,
    required String numeroBoletosTexto,
  }) {
    int numeroBoletos = int.parse(numeroBoletosTexto.trim());

    double tarifaBase = obtenerTarifaRuta(ruta);
    double subtotal = tarifaBase * numeroBoletos;

    double porcentajeDescuento = obtenerPorcentajeDescuento(tipoPasajero);
    double descuento = subtotal * porcentajeDescuento;

    double subtotalConDescuento = subtotal - descuento;
    double iva = subtotalConDescuento * 0.15;
    double total = subtotalConDescuento + iva;

    return BoletoModelo(
      nombrePasajero: nombrePasajero.trim(),
      ruta: ruta,
      tipoPasajero: tipoPasajero,
      numeroBoletos: numeroBoletos,
      subtotal: subtotal,
      descuento: descuento,
      iva: iva,
      total: total,
    );
  }
}
