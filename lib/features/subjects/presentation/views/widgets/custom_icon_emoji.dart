import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

class CustomIconEmoji extends StatelessWidget {
  final String emoji;
  final bool? isSelected;
  final void Function()? onTap;
  final int? backgroundColor;
  const CustomIconEmoji({
    super.key,
    required this.emoji,
    this.isSelected,
    this.onTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: isSelected != null
              ? Border.all(color: AppColors.purple500)
              : null,
          borderRadius: BorderRadius.circular(10),
          color: backgroundColor == null
              ? AppColors.purple200
              : Color(backgroundColor!),
        ),
        child: Text(emoji),
      ),
    );
  }
}
