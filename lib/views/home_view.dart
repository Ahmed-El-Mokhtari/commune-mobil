import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/app_nav.dart';
import '../widgets/about_banner.dart';
import '../widgets/home_header.dart';
import '../widgets/home_service_card.dart';
import 'service_entries.dart';

/// Onglet « الرئيسية » : reproduction de la maquette de référence.
/// Toutes les dimensions sont proportionnelles à la largeur de l'écran
/// (u = largeur / 941, la largeur de la maquette).
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // Dégradé orange → crème sous l'en-tête (couleurs relevées sur la maquette).
  static const double _gradientStartY = 1056;
  static const double _gradientEndY = 1500;
  static const List<(double, Color)> _gradient = [
    (1056, Color(0xFFF07D0D)),
    (1070, Color(0xFFF58411)),
    (1100, Color(0xFFFC8B19)),
    (1140, Color(0xFFFD9833)),
    (1180, Color(0xFFFEA64C)),
    (1220, Color(0xFFFEB56A)),
    (1260, Color(0xFFFEC184)),
    (1300, Color(0xFFFDCD9E)),
    (1340, Color(0xFFFDDBBA)),
    (1380, Color(0xFFFDE7D4)),
    (1420, Color(0xFFFDF0E7)),
    (1460, Color(0xFFFDF5F2)),
    (1500, Color(0xFFFDF4EF)),
  ];

  Widget _card(double u, ServiceEntry e,
      {required double w, required double h, required double cx, required double inset}) {
    return Builder(
      builder: (context) => HomeServiceCard(
        u: u,
        title: e.title,
        subtitle: e.subtitle,
        iconAsset: e.imageAsset,
        iconWidth: w,
        iconHeight: h,
        iconCenterX: cx,
        textRightInset: inset,
        onTap: () => e.open(context),
      ),
    );
  }

  // Dans une interface RTL le premier enfant d'une Row est à droite :
  // الإعلانات / التبليغات à droite, تقييم الخدمات / الشكايات à gauche, comme sur la maquette.
  Widget _row(double u, Widget right, Widget left) => Row(
        children: [
          Expanded(child: right),
          SizedBox(width: 32 * u),
          Expanded(child: left),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFDF4EF),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final u = constraints.maxWidth / 941;
            final contentHeight = (1505 + 30) * u;
            final totalHeight = math.max(constraints.maxHeight, contentHeight);
            final headerHeight = HomeHeader.designHeight * u;
            final gradientHeight = (_gradientEndY - _gradientStartY) * u;

            return SingleChildScrollView(
              child: SizedBox(
                height: totalHeight,
                child: Stack(
                  children: [
                    // Dégradé orange → crème derrière les cartes.
                    Positioned(
                      left: 0,
                      right: 0,
                      top: headerHeight,
                      height: gradientHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [for (final g in _gradient) g.$2],
                            stops: [for (final g in _gradient) (g.$1 - _gradientStartY) / (_gradientEndY - _gradientStartY)],
                          ),
                        ),
                      ),
                    ),
                    Positioned(left: 0, right: 0, top: 0, child: HomeHeader(u: u)),
                    Positioned(
                      left: 48 * u,
                      right: 48 * u,
                      top: 1060 * u,
                      child: Column(
                        children: [
                          _row(
                            u,
                            _card(u, announcementsService, w: 74, h: 81, cx: 98, inset: 54),
                            _card(u, surveyService, w: 93, h: 87, cx: 90, inset: 42),
                          ),
                          SizedBox(height: 26 * u),
                          _row(
                            u,
                            _card(u, reportsService, w: 70, h: 93, cx: 99, inset: 54),
                            _card(u, complaintsService, w: 84, h: 83, cx: 91, inset: 63),
                          ),
                          SizedBox(height: 33 * u),
                          AboutBanner(u: u, onTap: () => AppNav.tab.value = AppNav.commune),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
