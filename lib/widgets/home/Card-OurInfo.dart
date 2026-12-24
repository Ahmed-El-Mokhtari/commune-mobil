import 'package:flutter/material.dart';

/// Carte « تقديم الجماعة » de l'accueil : icône d'information, séparateur orange,
/// titre, description, silhouette de la ville et chevron (mesures de la maquette, en `u`).
class AboutBanner extends StatelessWidget {
  final double u;
  final VoidCallback onTap;
  const AboutBanner({super.key, required this.u, required this.onTap});

  static const double designHeight = 120;
  static const Color _orange = Color(0xFFF37707);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(44 * u);
    return Container(
      height: designHeight * u,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFCEDE2), Color(0xFFFCE1CD)],
        ),
        border: Border.all(color: const Color(0xFFF2C29D), width: 2 * u),
        boxShadow: [
          BoxShadow(
              color: const Color(0x26B8540A),
              blurRadius: 18 * u,
              offset: Offset(0, 6 * u)),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              Positioned(
                left: 528 * u,
                bottom: 1 * u,
                width: 257 * u,
                child: ExcludeSemantics(
                    child: Image.asset('assets/images/home/skyline.png')),
              ),
              Positioned(
                left: 37 * u,
                top: (designHeight - 57) / 2 * u,
                width: 58 * u,
                child: ExcludeSemantics(
                    child: Icon(Icons.info_outline_rounded,
                        size: 58 * u, color: _orange)),
              ),
              Positioned(
                left: 133 * u,
                top: 27 * u,
                width: 3.5 * u,
                height: 66 * u,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: _orange,
                      borderRadius: BorderRadius.circular(2 * u)),
                ),
              ),
              Positioned(
                left: 177 * u,
                top: 0,
                bottom: 0,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تقديم الجماعة',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 40 * u,
                            height: 1.25,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF1F2A33),
                          ),
                        ),
                        Text(
                          'تعرف على جماعة بركان ومهامها',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontSize: 29 * u,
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
              Positioned(
                right: 28 * u,
                top: 0,
                bottom: 0,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Center(
                      child: Icon(Icons.chevron_right_rounded,
                          size: 52 * u, color: _orange)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
