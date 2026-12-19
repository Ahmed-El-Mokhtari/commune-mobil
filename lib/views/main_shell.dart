import 'package:flutter/material.dart';

import '../services/app_nav.dart';
import '../widgets/app_bottom_nav.dart';
import 'commune_view.dart';
import 'home_view.dart';
import 'my_requests_view.dart';
import 'services_view.dart';

/// Navigation principale : الرئيسية · الخدمات · طلباتي · الجماعة.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _pages = [
    HomeView(),
    ServicesView(),
    MyRequestsView(),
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
