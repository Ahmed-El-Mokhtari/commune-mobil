import 'package:flutter/material.dart';

import '../../theme.dart';

/// Affiche une note sous forme d'étoiles (pleines et grisées).
class StarsRow extends StatelessWidget {
  final int value;
  final double size;
  const StarsRow(this.value, {super.key, this.size = 18});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (i) => Icon(
          Icons.star_rounded,
          size: size,
          color: i < value ? AppColors.star : AppColors.starOff,
        ),
      ),
    );
  }
}
