import 'package:flutter/material.dart';

/// Palette de l'application (identité orange de la Commune de Berkane).
class AppColors {
  static const orange = Color(0xFFE97816);
  static const orangeDk = Color(0xFFC25E08);
  static const orangeSoft = Color(0xFFF5A64A);
  static const orangeLt = Color(0xFFFFEBD3);
  static const background = Color(0xFFFFF5E9);
  static const text = Color(0xFF263238);
  static const muted = Color(0xFF6B7A83);
  static const border = Color(0xFFEFD9C0);
  static const success = Color(0xFF2E8B3D);
  static const successLt = Color(0xFFE6F4E8);
  static const error = Color(0xFFD33F3F);
  static const errorLt = Color(0xFFFDEAEA);
  static const star = Color(0xFFF5A623);
  static const starOff = Color(0xFFE3D8CA);
}

class AppShadows {
  static const card = [
    BoxShadow(color: Color(0x1AE97816), blurRadius: 18, offset: Offset(0, 6)),
  ];
}

const String kFontFamily = 'Tajawal';

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.orange).copyWith(
    primary: AppColors.orange,
    onPrimary: Colors.white,
    error: AppColors.error,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: kFontFamily,
    scaffoldBackgroundColor: AppColors.background,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.orangeLt,
      height: 70,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: kFontFamily,
          fontSize: 12.5,
          fontWeight: states.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w500,
          color: states.contains(WidgetState.selected) ? AppColors.orange : AppColors.muted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 26,
          color: states.contains(WidgetState.selected) ? AppColors.orange : AppColors.muted,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.orange,
        foregroundColor: Colors.white,
        minimumSize: const Size(64, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontFamily: kFontFamily, fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        minimumSize: const Size(64, 52),
        side: const BorderSide(color: AppColors.border, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontFamily: kFontFamily, fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
  );
}

OutlineInputBorder _border(Color color, [double width = 1.2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );

/// Style commun des champs de saisie (appliqué champ par champ).
InputDecoration fieldDecoration({
  required String label,
  String? hint,
  IconData? icon,
  String? errorText,
  bool alignLabelWithHint = false,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    errorText: errorText,
    alignLabelWithHint: alignLabelWithHint,
    prefixIcon: icon == null ? null : Icon(icon),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    border: _border(AppColors.border),
    enabledBorder: _border(AppColors.border),
    focusedBorder: _border(AppColors.orange, 2),
    errorBorder: _border(AppColors.error),
    focusedErrorBorder: _border(AppColors.error, 2),
  );
}

/// Barre supérieure commune des écrans secondaires.
AppBar buildAppBar(String title) => AppBar(
      title: Text(title),
      centerTitle: true,
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: const TextStyle(
        fontFamily: kFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: AppColors.text,
      ),
    );
