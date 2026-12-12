import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Thème global : couleurs, police et style des boutons.
class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Atkinson',
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.sage),
      scaffoldBackgroundColor: AppColors.background,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.button,
          foregroundColor: Colors.black,
          elevation: 0,
          minimumSize: const Size.fromHeight(55),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
    );
  }
}
