import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

abstract class AppStyles {
  static const TextStyle blackTitle1 = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static const TextStyle blackTitle2 = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 20,
    color: Colors.black,
  );
  static const TextStyle blackTitle3 = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 17,
    color: Colors.black,
  );
  static const TextStyle blackSubTitle = TextStyle(
    color: Colors.black,
    fontSize: 16,
  );
  static const TextStyle whiteTitle1 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static const TextStyle whiteTitle2 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static const TextStyle whiteSubTitle1 = TextStyle(
    fontSize: 13,
    color: AppColors.cardLight,
  );
  static const TextStyle whiteSubTitle2 = TextStyle(
    fontSize: 10,
    color: AppColors.cardLight,
  );

  static TextStyle greySubTitle1 = TextStyle(
    color: Colors.grey.shade600,
    fontSize: 13,
  );

  static TextStyle greySubTitle2 = TextStyle(
    color: Colors.grey.shade600,
    fontSize: 11,
  );
}
