import 'package:flutter/material.dart';

class AppColors {
  // ===============================
  // 💜 Purple Scale (Main Brand)
  // ===============================
  static const Color purple50 = Color(0xFFF5F3FF);
  static const Color purple100 = Color(0xFFEDE9FE);
  static const Color purple200 = Color(0xFFDDD6FE);
  static const Color purple300 = Color(0xFFC4B5FD);
  static const Color purple400 = Color(0xFFA78BFA);
  static const Color purple500 = Color(0xFF8B5CF6); // primary
  static const Color purple600 = Color(0xFF7C3AED);
  static const Color purple700 = Color(0xFF6D28D9);
  static const Color purple800 = Color(0xFF5B21B6);
  static const Color purple900 = Color(0xFF4C1D95);

  // ===============================
  // 🌞 Light Theme
  // ===============================
  static const Color primaryLight = Color(0xff772ef9);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFF1A1A2E);

  static const Color secondaryLight = purple200;
  static const Color accentLight = purple100;
  static const Color mutedLight = Color(0xFFF3F4F6);
  static const Color borderLight = Color(0xFFE5E7EB);

  // ===============================
  // 🌙 Dark Theme
  // ===============================
  static const Color primaryDark = purple400;
  //static const Color backgroundDark = Color(0xFF0F0F1E);
  static const Color backgroundDark = Color(0xFF202938);
  static const Color cardDark = Color(0xFF1A1A2E);
  static const Color textDark = Color(0xFFF5F5F7);

  static const Color secondaryDark = purple700;
  static const Color accentDark = purple800;
  static const Color mutedDark = purple900;
  static const Color borderDark = Color(0xFF27293D);

  // ===============================
  // 📊 Charts / Gradients
  // ===============================
  static const List<Color> chartColors = [
    purple600,
    purple500,
    purple400,
    purple300,
    purple200,
  ];

  // ===============================
  // 🌈 Gradient (optional but useful)
  // ===============================
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xff8922f8), AppColors.primaryLight, Color(0xff5837f6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xff913cf9), Color(0xff7549f8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
