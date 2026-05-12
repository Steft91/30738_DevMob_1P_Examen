import 'package:flutter/material.dart';

class ABoton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final bool esPrincipal;

  const ABoton({
    super.key,
    required this.texto,
    required this.onPressed,
    this.esPrincipal = true,
  });

  @override
  Widget build(BuildContext context) {
    if (esPrincipal) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(onPressed: onPressed, child: Text(texto)),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(onPressed: onPressed, child: Text(texto)),
    );
  }
}
