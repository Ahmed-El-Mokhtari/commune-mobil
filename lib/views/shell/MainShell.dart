import 'package:flutter/material.dart';

import '../../services/shared/AppNav.dart';
import '../../widgets/shell/AppBottomNav.dart';
import '../commune/OurInfoView.dart';
import '../home/HomePage.dart';
import '../services/ServicesViewCard.dart';

/// Navigation principale : الرئيسية · الخدمات · الجماعة.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _pages = [
    HomeView(),
    ServicesView(),
    CommuneView(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppNav.tab,
      builder: (context, index, _) => PopScope(
        // Retour système : revenir d'abord à l'accueil avant de quitter l'application.
        canPop: index == AppNav.home,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) AppNav.tab.value = AppNav.home;
        },
        child: Scaffold(
          body: IndexedStack(index: index, children: _pages),
          bottomNavigationBar: AppBottomNav(
            selectedIndex: index,
            onSelected: (i) => AppNav.tab.value = i,
          ),
        ),
      ),
    );
  }
}
