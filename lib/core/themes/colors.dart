// lib/core/themes/colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Colores principales de ShopMaster
  static const Color primaryBlue = Color(0xFF187EBE);
  static const Color darkBlue = Color(0xFF05314D);
  static const Color lightBlue = Color(0xFFE3F2FD);

  // Colores secundarios
  static const Color secondary = Color(0xFF4CAF50);
  static const Color accent = Color(0xFFFF9800);

  // Colores neutros
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF212121);
  static const Color onBackground = Color(0xFF757575);

  // Estados
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Gradientes
  static Gradient primaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, darkBlue],
  );
}