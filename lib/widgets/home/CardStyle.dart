import 'package:flutter/material.dart';

/// Carte de service de l'accueil, proportions et dimensions de la maquette
/// (toutes les mesures sont exprimées en `u` = largeur écran / 941).
class HomeServiceCard extends StatelessWidget {
  final double u;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Taille et position de l'icône (en pixels de maquette).
  final double iconWidth;
  final double iconHeight;
  final double iconCenterX;

  /// Distance entre le bord droit de la carte et le texte (pixels de maquette).
  final double textRightInset;
  final VoidCallback onTap;

  const HomeServiceCard({
    super.key,
    required this.u,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconWidth,
    required this.iconHeight,
    required this.iconCenterX,
    required this.textRightInset,
    required this.onTap,
  });

  static const double designHeight = 133;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(40 * u);
    return Container(
      height: designHeight * u,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFDF6F2), Color(0xFFFDE2CE)],
        ),
        border: Border.all(color: const Color(0xCCFFFFFF), width: 2 * u),
        boxShadow: [
          BoxShadow(
            color: const Color(0x40B8540A),
            blurRadius: 26 * u,
            offset: Offset(0, 10 * u),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Stack(
            children: [
              Positioned(
                left: (iconCenterX - iconWidth / 2) * u,
                top: (designHeight - iconHeight) / 2 * u,
                width: iconWidth * u,
                height: iconHeight * u,
                child: ExcludeSemantics(
                    child: Icon(icon,
                        size: iconWidth * u, color: const Color(0xFFF07415))),
              ),
              Positioned(
                right: textRightInset * u,
                top: 0,
                bottom: 0,
                left: (iconCenterX + iconWidth / 2 + 10) * u,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          title,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 38 * u,
                            height: 1.25,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF1F2A33),
                          ),
                        ),
                        Text(
                          subtitle,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 28 * u,
                            height: 1.3,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF4B5660),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
