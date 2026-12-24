import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'theme.dart';
import 'views/splash/SplashView.dart';

void main() {
  runApp(const BerkaneApp());
}

class BerkaneApp extends StatelessWidget {
  const BerkaneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'جماعة بركان - الخدمات الرقمية',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // Toute l'application est en arabe : sens de lecture droite → gauche (RTL).
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const SplashView(),
    );
  }
}
