import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

class CustomInducators extends StatelessWidget {
  final bool _isActive;
  const CustomInducators({super.key, required bool isActive})
    : _isActive = isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      width: _isActive ? 25 : 10,
      height: 5,
      decoration: BoxDecoration(
        color: _isActive ? AppColors.primaryLight : Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
