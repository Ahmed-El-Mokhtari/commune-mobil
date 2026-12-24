import 'package:flutter/material.dart';

/// En-tête de l'accueil : reproduction fidèle de la maquette
/// (photo de la Commune avec palmiers et ciel, logo, titre arabe, slogan, décoration orange).
///
/// `assets/images/home/header.png` est la partie supérieure de l'image de référence,
/// utilisée telle quelle (pixels non modifiés).
class HomeHeader extends StatelessWidget {
  /// Unité de mise à l'échelle : largeur de l'écran / 941 (largeur de la maquette).
  final double u;
  const HomeHeader({super.key, required this.u});

  static const double designHeight = 1056;
  static const Color seamColor = Color(0xFFF07D0D);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 941 * u,
      height: designHeight * u,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Semantics(
            image: true,
            label: 'الخدمات الرقمية لجماعة بركان - معاً من أجل مدينة أفضل',
            child: Image.asset(
              'assets/images/home/header.png',
              fit: BoxFit.fill,
              filterQuality: FilterQuality.medium,
            ),
          ),
          // Fondu vers la couleur de départ du dégradé orange (raccord sans couture).
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 26 * u,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00F07D0D), seamColor],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
