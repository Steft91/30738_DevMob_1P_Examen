import 'package:flutter/material.dart';
import 'package:examen1u1/theme/index.dart';

class ACard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const ACard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: EsquemaColor.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: EsquemaColor.borde),
      ),
      child: child,
    );
  }
}
