import 'package:flutter/material.dart';

/// Texte toujours lu de gauche à droite (numéros, identifiants, e-mails, coordonnées).
class LtrText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const LtrText(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Text(text, style: style),
      );
}
