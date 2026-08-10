import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

ThemeData darkTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.backgroundDark,
  primaryColor: AppColors.primaryDark,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.backgroundDark,
  ),
  splashFactory: NoSplash.splashFactory,
);
