import 'package:flutter/material.dart';

class AppColors {
  static const hijauTua = Color(0xFF0B3D14);
  static const hijau = Color(0xFF1B5E20);
  static const hijauTerang = Color(0xFF2E7D32);
  static const emas = Color(0xFFFFD54F);
  static const emasTua = Color(0xFF8A5F00);
  static const emasTerang = Color(0xFFB8860B);
  static const latar = Color(0xFFF3F8F1);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.hijau),
      scaffoldBackgroundColor: AppColors.latar,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.hijau,
        foregroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.white),
        actionsIconTheme: IconThemeData(color: Colors.white),
      ),
    );
  }
}