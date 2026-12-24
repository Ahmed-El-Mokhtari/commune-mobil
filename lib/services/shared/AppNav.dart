import 'package:flutter/foundation.dart';

/// Onglet actif de la navigation principale (permet de changer d'onglet depuis n'importe quel écran).
class AppNav {
  AppNav._();

  static const int home = 0;
  static const int services = 1;
  static const int commune = 2;

  static final ValueNotifier<int> tab = ValueNotifier<int>(home);
}
